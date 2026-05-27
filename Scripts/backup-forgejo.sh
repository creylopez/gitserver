#!/usr/bin/env bash
set -euo pipefail

# Forgejo Kubernetes Backup Script
# Uses `forgejo dump` inside the running pod to create a complete backup
# including database, repos, config, attachments, and LFS data.

NAMESPACE="forgejo-repo"
BACKUP_DIR="${BACKUP_DIR:-/tmp/forgejo-backups}"
RETENTION_DAYS="${RETENTION_DAYS:-30}"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_FILE="forgejo-backup-${TIMESTAMP}.zip"
FORGEJO_POD="${FORGEJO_POD:-}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

info()  { echo -e "${GREEN}[INFO]${NC}  $*"; }
warn()  { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error() { echo -e "${RED}[ERROR]${NC} $*"; }

cleanup() {
    if [[ -n "${TMP_FILE:-}" && -f "$TMP_FILE" ]]; then
        rm -f "$TMP_FILE"
    fi
}
trap cleanup EXIT

# --- Find the Forgejo pod ---
find_forgejo_pod() {
    if [[ -n "$FORGEJO_POD" ]]; then
        echo "$FORGEJO_POD"
        return
    fi

    local pod
    # Try several common label selectors for Forgejo/Gitea
    for selector in \
        'app.kubernetes.io/name in (forgejo, gitea)' \
        'app.kubernetes.io/instance=forgejo' \
        'app=forgejo' \
        'app=gitea'; do

        pod="$(kubectl -n "$NAMESPACE" get pods \
            -l "$selector" \
            --field-selector='status.phase=Running' \
            -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)" || true

        if [[ -n "$pod" ]]; then
            echo "$pod"
            return
        fi
    done

    # Last resort: pick the first running pod that is NOT a database
    pod="$(kubectl -n "$NAMESPACE" get pods \
        --field-selector='status.phase=Running' \
        -o name 2>/dev/null \
        | grep -ivE 'postgres|mysql|mariadb|pgsql|database|db-' \
        | head -1 \
        | sed 's|^pod/||')" || true

    if [[ -z "$pod" ]]; then
        error "No Forgejo pod found in namespace '$NAMESPACE'"
        exit 1
    fi

    echo "$pod"
}

# --- Run backup ---
run_backup() {
    local pod="$1"

    info "Using pod: $pod"

    mkdir -p "$BACKUP_DIR"

    # Run forgejo dump inside the pod as the git user, write to /tmp inside the container
    info "Running forgejo dump (this may take a while)..."
    kubectl exec -n "$NAMESPACE" "$pod" -- \
        su - git -c "/usr/local/bin/forgejo dump \
        --file '/tmp/${BACKUP_FILE}' \
        --database postgres \
        --skip-repo-archives \
        --skip-log" \
        | tee /dev/null

    # Copy the backup file from the pod
    info "Copying backup from pod..."
    TMP_FILE="$(mktemp)"
    kubectl cp "${NAMESPACE}/${pod}:/tmp/${BACKUP_FILE}" "$TMP_FILE" >/dev/null 2>&1

    # Move to final location
    mv "$TMP_FILE" "${BACKUP_DIR}/${BACKUP_FILE}"
    info "Backup saved: ${BACKUP_DIR}/${BACKUP_FILE}"

    # Clean up the backup file inside the pod
    kubectl exec -n "$NAMESPACE" "$pod" -- rm -f "/tmp/${BACKUP_FILE}"
}

# --- Prune old backups ---
prune_old_backups() {
    if [[ $RETENTION_DAYS -le 0 ]]; then
        return
    fi

    info "Pruning backups older than ${RETENTION_DAYS} days..."
    find "$BACKUP_DIR" -name 'forgejo-backup-*.zip' -type f -mtime "+${RETENTION_DAYS}" \
        -exec rm -v {} \;
}

# --- Main ---
main() {
    echo "============================================"
    echo " Forgejo Backup"
    echo " Namespace:  $NAMESPACE"
    echo " Timestamp:  $TIMESTAMP"
    echo " Backup dir: $BACKUP_DIR"
    echo " Retention:  ${RETENTION_DAYS} days"
    echo "============================================"
    echo

    # Verify kubectl is available
    if ! command -v kubectl &>/dev/null; then
        error "kubectl is required but not found in PATH"
        exit 1
    fi

    # Verify cluster access
    if ! kubectl cluster-info &>/dev/null; then
        error "Cannot connect to Kubernetes cluster"
        exit 1
    fi

    local pod
    pod="$(find_forgejo_pod)"
    run_backup "$pod"
    prune_old_backups

    echo
    info "Backup complete: ${BACKUP_DIR}/${BACKUP_FILE}"

    local size
    size="$(du -h "${BACKUP_DIR}/${BACKUP_FILE}" | cut -f1)"
    info "Backup size: $size"
}

main "$@"
