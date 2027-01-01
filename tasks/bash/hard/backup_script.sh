#!/bin/bash

# Automated backup script with rotation.
# Backs up files and databases, compresses them with tar/gzip,
# keeps the last 7 backups, logs everything, and writes a manifest.

set -euo pipefail

BACKUP_DIR="${BACKUP_DIR:-/var/backups}"
LOG_FILE="${LOG_FILE:-$BACKUP_DIR/backup.log}"
KEEP_LAST="${KEEP_LAST:-7}"
MIN_FREE_MB="${MIN_FREE_MB:-500}"
NOTIFY_EMAIL="${NOTIFY_EMAIL:-}"
SOURCE_DIRS=(${SOURCE_DIRS:-/etc /home /var/www})
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
MANIFEST="$BACKUP_DIR/manifest_$TIMESTAMP.txt"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

log() {
    local level="$1"; shift
    local message="[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $*"
    echo -e "$message"
    mkdir -p "$(dirname "$LOG_FILE")"
    echo "$message" >> "$LOG_FILE"
}

notify_failure() {
    local message="$1"
    log "ERROR" "$message"
    if [ -n "$NOTIFY_EMAIL" ] && command -v mail >/dev/null 2>&1; then
        echo "$message" | mail -s "Backup failed on $(hostname)" "$NOTIFY_EMAIL" || true
    fi
}

trap 'notify_failure "Backup failed at line $LINENO"' ERR

check_disk_space() {
    local available_mb
    available_mb="$(df -Pm "$BACKUP_DIR" | awk 'NR==2 {print $4}')"
    log "INFO" "Available disk space: ${available_mb} MB"
    if [ "$available_mb" -lt "$MIN_FREE_MB" ]; then
        notify_failure "Not enough disk space: ${available_mb} MB available, ${MIN_FREE_MB} MB required"
        exit 1
    fi
}

backup_databases() {
    local db_dir="$1"
    mkdir -p "$db_dir"

    if [ -n "${PGDATABASE:-}" ] && command -v pg_dump >/dev/null 2>&1; then
        log "INFO" "Backing up PostgreSQL database: $PGDATABASE"
        pg_dump "$PGDATABASE" > "$db_dir/postgres_$PGDATABASE.sql"
    fi

    if [ -n "${MYSQL_DATABASE:-}" ] && command -v mysqldump >/dev/null 2>&1; then
        log "INFO" "Backing up MySQL database: $MYSQL_DATABASE"
        mysqldump "$MYSQL_DATABASE" > "$db_dir/mysql_$MYSQL_DATABASE.sql"
    fi
}

rotate_backups() {
    log "INFO" "Rotating backups, keeping last $KEEP_LAST"
    # List newest first, delete everything after KEEP_LAST.
    ls -1t "$BACKUP_DIR"/backup_*.tar.gz 2>/dev/null | tail -n +"$((KEEP_LAST + 1))" | while read -r old; do
        log "INFO" "Removing old backup: $old"
        rm -f "$old"
    done
}

main() {
    mkdir -p "$BACKUP_DIR"
    log "INFO" "Starting backup"
    check_disk_space

    STAGING="$(mktemp -d)"
    trap 'rm -rf "$STAGING"' EXIT

    backup_databases "$STAGING/databases"

    local existing=()
    for dir in "${SOURCE_DIRS[@]}"; do
        if [ -d "$dir" ]; then
            existing+=("$dir")
        else
            log "WARN" "Skipping missing directory: $dir"
        fi
    done

    log "INFO" "Creating archive: $ARCHIVE"
    tar -czf "$ARCHIVE" "${existing[@]}" -C "$STAGING" databases 2>/dev/null || \
        tar -czf "$ARCHIVE" "${existing[@]}"

    {
        echo "Backup manifest"
        echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Archive: $ARCHIVE"
        echo "Size: $(du -h "$ARCHIVE" | cut -f1)"
        echo "Sources: ${existing[*]}"
        echo "PostgreSQL: ${PGDATABASE:-none}"
        echo "MySQL: ${MYSQL_DATABASE:-none}"
        echo "Contents:"
        tar -tzf "$ARCHIVE" | head -n 100
    } > "$MANIFEST"

    rotate_backups
    echo -e "${GREEN}Backup completed successfully: $ARCHIVE${NC}"
    log "INFO" "Backup completed successfully: $ARCHIVE"
    log "INFO" "Manifest written: $MANIFEST"
}

main "$@"
