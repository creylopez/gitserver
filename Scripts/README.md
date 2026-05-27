# Forgejo Kubernetes Scripts

Scripts to back up and restore a Forgejo instance running in Kubernetes.

## `backup-forgejo.sh`

Creates a complete backup by executing `forgejo dump` inside the pod and copying the archive locally.

### Usage

```bash
# Default run
./backup-forgejo.sh

# Custom backup directory
BACKUP_DIR=/srv/backups ./backup-forgejo.sh

# Custom retention (0 = keep forever)
RETENTION_DAYS=7 ./backup-forgejo.sh

# Target a specific pod
FORGEJO_POD=forgejo-7d8f9c6b-abc123 ./backup-forgejo.sh
```

### Schedule with cron

```cron
0 2 * * * /home/creylopez/Forgejo/Scripts/backup-forgejo.sh
```

### Defaults

| Variable        | Default               | Description                     |
|-----------------|-----------------------|---------------------------------|
| `NAMESPACE`     | `forgejo-repo`        | Kubernetes namespace            |
| `BACKUP_DIR`    | `/tmp/forgejo-backups`| Local backup destination        |
| `RETENTION_DAYS`| `30`                  | Days to keep backups (0=forever)|

---

## `restore-forgejo.sh`

Restores a backup created by `backup-forgejo.sh` into a target namespace. Scales
down the deployment, restores the database and data files via a helper pod with
the PVC mounted, then scales back up.

### Usage

```bash
# Use latest backup, default namespace (gitserver)
./restore-forgejo.sh

# Specify backup file
./restore-forgejo.sh /tmp/forgejo-backups/forgejo-backup-20260526-115107.zip

# Specify backup file and target namespace
./restore-forgejo.sh /path/to/backup.zip gitserver

# Override database config (e.g. external cloud-native PG cluster)
DB_HOST=pg-cluster-rw.cloudnative.svc.cluster.local \
DB_NAME=forgejo \
DB_USER=forgejo \
DB_PASS=secret \
./restore-forgejo.sh
```

### Database config resolution

`read_db_config()` resolves connection details in this priority order:

1. **Environment variables** — `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASS` — for
   manual override or external databases (cloud-native PG, RDS, etc.)
2. **Kubernetes secrets** — iterates known names (`forgejo-postgresql`,
   `gitea-postgresql`, `sqlforgejo-pass`) and probes common key variants
3. **Running pod exec** (last resort) — reads `app.ini` from a running Forgejo
   pod

The script does **not** require the Forgejo pod to be running to determine the
DB config — it works with external databases (CloudNativePG, CrunchyData, RDS,
etc.) as long as a secret with the expected keys exists in the target namespace.

> **Troubleshooting: "Failed to read database configuration"**
>
> If the error occurs, none of the three methods found credentials. Common fixes:
>
> 1. **Secret name mismatch** — The script only checks secrets named
>    `forgejo-postgresql`, `gitea-postgresql`, and `sqlforgejo-pass`. Many
>    operators (CloudNativePG, CrunchyData) create secrets with different names
>    (e.g. `<cluster>-app`, `<cluster>-pguser-<user>`). Use environment
>    variables instead:
>    ```bash
>    DB_HOST=pg-cluster-rw.svc.cluster.local \
>    DB_NAME=forgejo \
>    DB_USER=forgejo \
>    DB_PASS=yourpassword \
>    ./restore-forgejo.sh
>    ```
>    To find your secret name: `kubectl get secrets -n <namespace>`
>
> 2. **Wrong namespace** — The restore script defaults to `gitserver` but your
>    Forgejo secrets/pods may be in a different namespace. Pass the namespace as
>    the second argument:
>    ```bash
>    ./restore-forgejo.sh /path/to/backup.zip <namespace>
>    ```

### What it restores

| Component    | Source in zip          | Target path                |
|--------------|------------------------|----------------------------|
| Database     | `forgejo-db.sql`       | PostgreSQL (via psql)      |
| Repositories| `repos/*`              | `/data/git/repositories`   |
| Attachments  | `data/attachments/*`   | `/data/gitea/attachments`  |
| Avatars      | `data/avatars/*`       | `/data/gitea/avatars`      |
| Packages     | `data/packages/*`      | `/data/gitea/packages`     |
| Other data   | `data/*`               | `/data/gitea/`             |

The target's `conf/app.ini` is preserved (host/DB settings differ between
environments). The backup's original `app.ini` is saved as
`conf/app.ini.backup` for reference.
