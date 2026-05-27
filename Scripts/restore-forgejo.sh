#!/usr/bin/env bash
set -euo pipefail

# Forgejo Kubernetes Restore Script
# Restores a backup (created by backup-forgejo.sh) into a target namespace.
#
# Usage:
#   ./restore-forgejo.sh [backup_file] [namespace]
#
# Defaults:
#   Backup:  latest from /tmp/forgejo-backups/
#   Namespace: gitserver

NAMESPACE="gitserver"
BACKUP_DIR="${BACKUP_DIR:-/tmp/forgejo-backups}"
BACKUP_FILE="${1:-}"
TARGET_NAMESPACE="${2:-$NAMESPACE}"
HELPER_IMAGE="alpine:3.23"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

info()  { echo -e "${GREEN}[INFO]${NC}  $*"; }
warn()  { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error() { echo -e "${RED}[ERROR]${NC} $*"; }

# --- Find the backup file ---
select_backup() {
    if [[ -n "$BACKUP_FILE" ]]; then
        if [[ -f "$BACKUP_FILE" ]]; then
            echo "$BACKUP_FILE"
            return
        fi
        if [[ -f "${BACKUP_DIR}/${BACKUP_FILE}" ]]; then
            echo "${BACKUP_DIR}/${BACKUP_FILE}"
            return
        fi
        error "Specified backup file not found: $BACKUP_FILE"
        exit 1
    fi

    local latest
    latest="$(ls -t "${BACKUP_DIR}/forgejo-backup-"*.zip 2>/dev/null | head -1)" || true
    if [[ -z "$latest" ]]; then
        error "No backup files found in ${BACKUP_DIR}"
        exit 1
    fi
    echo "$latest"
}

# --- Detect the Forgejo deployment name ---
get_deployment_name() {
    local name
    name="$(kubectl -n "$TARGET_NAMESPACE" get deployment -l app.kubernetes.io/instance=forgejo -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)" || true
    if [[ -z "$name" ]]; then
        name="$(kubectl -n "$TARGET_NAMESPACE" get deployment -l app=forgejo -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)" || true
    fi
    if [[ -z "$name" ]]; then
        name="$(kubectl -n "$TARGET_NAMESPACE" get deployment -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)" || true
    fi
    echo "$name"
}

# --- Get a running Forgejo pod ---
get_running_pod() {
    kubectl -n "$TARGET_NAMESPACE" get pods -l app.kubernetes.io/instance=forgejo \
        --field-selector='status.phase=Running' \
        -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || true
}

# --- Wait for all Forgejo pods to terminate ---
wait_for_pods_gone() {
    info "Waiting for Forgejo pods to terminate..."
    for i in $(seq 1 30); do
        local count
        count="$(kubectl -n "$TARGET_NAMESPACE" get pods -l app.kubernetes.io/instance=forgejo \
            --field-selector='status.phase=Running' -o name 2>/dev/null | wc -l)"
        if [[ "$count" -eq 0 ]]; then
            info "All pods terminated."
            return
        fi
        sleep 2
    done
    warn "Timed out waiting for pods to terminate."
}

# --- Scale deployment ---
scale_deployment() {
    local replicas="$1"
    local deploy_name
    deploy_name="$(get_deployment_name)"
    if [[ -z "$deploy_name" ]]; then
        error "No Forgejo deployment found in namespace '$TARGET_NAMESPACE'"
        exit 1
    fi
    info "Scaling deployment '$deploy_name' to ${replicas} replicas..."
    kubectl -n "$TARGET_NAMESPACE" scale "deployment/$deploy_name" --replicas="$replicas"
}

# --- Read database config ---
read_db_config() {
    # Sources, in priority order:
    #   1. Environment variables (DB_HOST, DB_NAME, DB_USER, DB_PASS)
    #   2. Known Kubernetes secrets in the target namespace
    #   3. Running pod exec (last resort)

    local db_host="" db_name="" db_user="" db_pass=""

    # --- 1. Environment variables ---
    if [[ -n "${DB_HOST:-}" && -n "${DB_NAME:-}" && -n "${DB_USER:-}" && -n "${DB_PASS:-}" ]]; then
        info "Using database config from environment variables"
        echo "${DB_HOST}|${DB_NAME}|${DB_USER}|${DB_PASS}"
        return
    fi

    # --- 2. Known Kubernetes secrets ---
    local secret_names=(
        "forgejo-postgresql"
        "gitea-postgresql"
        "sqlforgejo-pass"
    )

    local secret key val
    for secret in "${secret_names[@]}"; do
        kubectl -n "$TARGET_NAMESPACE" get secret "$secret" &>/dev/null || continue

        info "Found secret '$secret'"

        # host
        for key in host hostname; do
            val="$(kubectl -n "$TARGET_NAMESPACE" get secret "$secret" -o jsonpath="{.data.$key}" 2>/dev/null | base64 -d)" || true
            if [[ -n "$val" ]]; then db_host="$val"; break; fi
        done

        # database name
        for key in database db-name db_name name; do
            val="$(kubectl -n "$TARGET_NAMESPACE" get secret "$secret" -o jsonpath="{.data.$key}" 2>/dev/null | base64 -d)" || true
            if [[ -n "$val" ]]; then db_name="$val"; break; fi
        done

        # username
        for key in username user db-user db_user; do
            val="$(kubectl -n "$TARGET_NAMESPACE" get secret "$secret" -o jsonpath="{.data.$key}" 2>/dev/null | base64 -d)" || true
            if [[ -n "$val" ]]; then db_user="$val"; break; fi
        done

        # password
        for key in password pass db-pass db_pass postgres-password; do
            val="$(kubectl -n "$TARGET_NAMESPACE" get secret "$secret" -o jsonpath="{.data.$key}" 2>/dev/null | base64 -d)" || true
            if [[ -n "$val" ]]; then db_pass="$val"; break; fi
        done

        if [[ -n "$db_host" && -n "$db_name" && -n "$db_user" && -n "$db_pass" ]]; then
            info "Database: ${db_name} on ${db_host} as ${db_user}"
            echo "${db_host}|${db_name}|${db_user}|${db_pass}"
            return
        fi

        # Reset partials and try next secret
        db_host=""; db_name=""; db_user=""; db_pass=""
    done

    # --- 3. Fallback: exec into running pod ---
    local pod
    pod="$(get_running_pod)"
    if [[ -n "$pod" ]]; then
        warn "No DB secret or env vars found. Falling back to reading app.ini from pod '$pod'..."
        local config
        config="$(kubectl -n "$TARGET_NAMESPACE" exec "$pod" -- cat /data/gitea/conf/app.ini 2>/dev/null)" || {
            error "Cannot read app.ini from Forgejo pod."
            return 1
        }

        db_host="$(echo "$config" | sed -n 's/^HOST *= *//p')"
        db_name="$(echo "$config" | sed -n 's/^NAME *= *//p')"
        db_user="$(echo "$config" | sed -n 's/^USER *= *//p')"
        db_pass="$(echo "$config" | sed -n 's/^PASSWD *= *//p')"

        if [[ -z "${db_pass:-}" ]]; then
            db_pass="$(kubectl -n "$TARGET_NAMESPACE" get secret sqlforgejo-pass \
                -o jsonpath='{.data.password}' 2>/dev/null | base64 -d)" || true
        fi
        if [[ -z "${db_user:-}" ]]; then
            db_user="$(kubectl -n "$TARGET_NAMESPACE" get secret sqlforgejo-pass \
                -o jsonpath='{.data.db_user}' 2>/dev/null | base64 -d)" || true
        fi

        if [[ -z "$db_host" || -z "$db_name" || -z "$db_user" ]]; then
            error "Incomplete DB config from pod fallback."
            return 1
        fi
        echo "${db_host}|${db_name}|${db_user}|${db_pass}"
        return
    fi

    error "Cannot determine database configuration."
    error "Set DB_HOST, DB_NAME, DB_USER, DB_PASS env vars or ensure a secret (forgejo-postgresql, gitea-postgresql, sqlforgejo-pass) exists in namespace '$TARGET_NAMESPACE'."
    return 1
}

# --- Detect Forgejo version from backup SQL dump ---
detect_backup_version() {
    local backup_zip="$1"
    local version
    version="$(unzip -p "$backup_zip" forgejo-db.sql 2>/dev/null \
        | sed -n "s/^INSERT INTO \"forgejo_sem_ver\" (\"version\") VALUES ('\(.*\)');/\1/p" \
        | head -1)" || true
    echo "${version:-unknown}"
}

# --- Detect target Forgejo version from deployment image tag ---
detect_target_version() {
    local deploy_name
    deploy_name="$(get_deployment_name)"
    if [[ -z "$deploy_name" ]]; then
        echo "unknown"
        return
    fi
    local image
    image="$(kubectl -n "$TARGET_NAMESPACE" get deployment "$deploy_name" \
        -o jsonpath='{.spec.template.spec.containers[0].image}' 2>/dev/null)" || true
    echo "${image##*:}"
}

# --- Compare major.minor versions (returns 0 if they differ) ---
versions_differ() {
    local v1="$1" v2="$2"
    local maj1="${v1%%.*}"
    local rest1="${v1#*.}"
    local min1="${rest1%%.*}"
    local maj2="${v2%%.*}"
    local rest2="${v2#*.}"
    local min2="${rest2%%.*}"
    [[ "$maj1" != "$maj2" || "$min1" != "$min2" ]]
}

# --- Drop and recreate the public schema in the target database ---
reset_db_schema() {
    local db_host="$1" db_name="$2" db_user="$3" db_pass="$4" db_port="$5"
    local pod_name="$6"
    info "Resetting database schema (dropping all tables)..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- sh -c "
        PGPASSWORD='${db_pass}' psql -h '${db_host}' -p '${db_port}' -U '${db_user}' -d '${db_name}' \
            -c 'DROP SCHEMA public CASCADE; CREATE SCHEMA public;' 2>&1
    " || {
        error "Failed to reset database schema."
        return 1
    }
    info "Database schema reset complete."
}

# --- Run the complete restore inside a single helper pod ---
run_restore() {
    local backup_zip="$1"
    local db_host="$2" db_name="$3" db_user="$4" db_pass="$5"
    local db_port="5432" pod_name="forgejo-restore"

    info "Starting helper pod (with PVC mount)..."
    kubectl run -n "$TARGET_NAMESPACE" "$pod_name" \
        --image="$HELPER_IMAGE" \
        --restart=Never \
        --overrides="{
          \"spec\": {
            \"containers\": [{
              \"name\": \"restore\",
              \"image\": \"$HELPER_IMAGE\",
              \"command\": [\"sleep\", \"3600\"],
              \"env\": [{\"name\":\"PGPASSWORD\",\"value\":\"$db_pass\"}],
              \"volumeMounts\": [{
                \"name\": \"forgejo-data\",
                \"mountPath\": \"/data\"
              }]
            }],
            \"volumes\": [{
              \"name\": \"forgejo-data\",
              \"persistentVolumeClaim\": {
                \"claimName\": \"forgejo-pvc\"
              }
            }]
          }
        }" 2>&1 | tail -1

    info "Waiting for helper pod to be ready..."
    kubectl -n "$TARGET_NAMESPACE" wait --for=condition=ready "pod/$pod_name" --timeout=60s

    info "Installing tools (unzip, postgresql-client)..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- apk add --no-cache unzip postgresql-client

    info "Copying backup zip into helper pod..."
    kubectl cp "$backup_zip" "${TARGET_NAMESPACE}/${pod_name}:/tmp/backup.zip"

    # --- Database restore ---
    info "Restoring database ${db_name} on ${db_host}..."
    if [[ "$db_host" == *:* ]]; then
        db_port="${db_host#*:}"
        db_host="${db_host%:*}"
    fi

    # Detect version mismatch and optionally reset schema
    local backup_ver target_ver
    backup_ver="$(detect_backup_version "$backup_zip")"
    target_ver="$(detect_target_version)"
    info "Backup Forgejo version: ${backup_ver}"
    info "Target Forgejo version: ${target_ver}"
    if [[ "$backup_ver" != "unknown" && "$target_ver" != "unknown" ]]; then
        if versions_differ "$backup_ver" "$target_ver"; then
            warn "Version mismatch detected!"
            warn "Backup: ${backup_ver}, Target: ${target_ver}"
            echo -n "Drop existing database schema and recreate from backup? [y/N] "
            read -r confirm
            if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                reset_db_schema "$db_host" "$db_name" "$db_user" "$db_pass" "$db_port" "$pod_name"
            else
                warn "Proceeding without schema reset. Restore may fail if schemas differ."
            fi
        fi
    fi

    # Extract SQL to file and restore via psql -f (avails piping issues with PGPASSWORD)
    info "Extracting SQL dump..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- sh -c "
        unzip -o /tmp/backup.zip forgejo-db.sql -d /tmp/ 2>&1
    "
    info "Running database restore..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- sh -c "
        PGPASSWORD='${db_pass}' psql -h '${db_host}' -p '${db_port}' -U '${db_user}' -d '${db_name}' \
            -f /tmp/forgejo-db.sql 2>&1
    " || warn "Database restore had warnings (may be OK)."

    # --- Repository restore ---
    info "Restoring repositories..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- sh -c "
        mkdir -p /data/git/repositories
        cd /tmp
        unzip -o /tmp/backup.zip 'repos/*'
        if [ -d /tmp/repos ]; then
            cp -a /tmp/repos/. /data/git/repositories/
            rm -rf /tmp/repos
        fi
    "

    # --- Data directory restore (attachments, avatars, etc.) ---
    # Preserve the target's conf/app.ini (host/DB settings are different)
    info "Restoring data files (attachments, avatars, etc.)..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- sh -c "
        mkdir -p /data/gitea
        cd /tmp
        unzip -o /tmp/backup.zip 'data/*'
        if [ -d /tmp/data ]; then
            rm -f /tmp/data/conf/app.ini
            rmdir /tmp/data/conf 2>/dev/null || true
            cp -a /tmp/data/. /data/gitea/
            rm -rf /tmp/data
        fi
    "

    # --- Save the backup app.ini as reference (don't overwrite target) ---
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- sh -c "
        cd /tmp
        unzip -o /tmp/backup.zip 'app.ini' 2>/dev/null || true
        if [ -f /tmp/app.ini ]; then
            cp /tmp/app.ini /data/gitea/conf/app.ini.backup
            echo 'Saved backup app.ini to conf/app.ini.backup'
            rm -f /tmp/app.ini
        fi
    "

    # --- Fix ownership ---
    info "Setting ownership to git user (uid 1000)..."
    kubectl exec -n "$TARGET_NAMESPACE" "$pod_name" -- chown -R 1000:1000 /data/git /data/gitea

    # --- Cleanup ---
    info "Cleaning up helper pod..."
    kubectl delete pod -n "$TARGET_NAMESPACE" "$pod_name" --wait=false 2>/dev/null || true
}

# --- Main ---
main() {
    echo "============================================"
    echo " Forgejo Restore"
    echo " Target namespace: $TARGET_NAMESPACE"
    echo "============================================"
    echo

    if ! command -v kubectl &>/dev/null; then
        error "kubectl is required but not found in PATH"
        exit 1
    fi
    if ! kubectl cluster-info &>/dev/null; then
        error "Cannot connect to Kubernetes cluster"
        exit 1
    fi

    local backup_zip
    backup_zip="$(select_backup)"
    info "Using backup: $backup_zip"
    if [[ ! -f "$backup_zip" ]]; then
        error "Backup file not found: $backup_zip"
        exit 1
    fi
    if [[ -z "$(get_deployment_name)" ]]; then
        error "No Forgejo deployment found in namespace '$TARGET_NAMESPACE'"
        exit 1
    fi

    # Confirm
    echo
    warn "This will DESTROY existing data in namespace '$TARGET_NAMESPACE' and replace it with backup data."
    echo -n "Are you sure you want to continue? [y/N] "
    read -r confirm
    if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
        info "Restore cancelled."
        exit 0
    fi
    echo

    # Read DB config (from secrets, env vars, or running pod)
    info "Reading database configuration..."
    local db_config
    db_config="$(read_db_config)" || {
        error "Failed to read database configuration."
        exit 1
    }
    IFS='|' read -r db_host db_name db_user db_pass <<< "$db_config"

    # Scale down
    scale_deployment 0
    wait_for_pods_gone

    # Restore everything
    run_restore "$backup_zip" "$db_host" "$db_name" "$db_user" "$db_pass"

    # Scale back up
    scale_deployment 1

    echo
    info "Restore complete!"
    info "Waiting for Forgejo pod to start..."

    for i in $(seq 1 30); do
        local pod
        pod="$(get_running_pod)"
        if [[ -n "$pod" ]]; then
            info "Forgejo pod '$pod' is running."
            break
        fi
        sleep 3
    done

    echo
    info "Monitor logs: kubectl -n ${TARGET_NAMESPACE} logs deployment/$(get_deployment_name) --tail=50 -f"
}

main "$@"
