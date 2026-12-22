#!/usr/bin/env bash

set -Eeuo pipefail
umask 077

# ============================================
# Automated Backup Script with Rotation
# ============================================

BACKUP_ROOT="${BACKUP_ROOT:-/var/backups/automated}"
LOG_DIR="${LOG_DIR:-/var/log/automated-backup}"
RETENTION="${RETENTION:-7}"
EMAIL="${EMAIL:-}"

BACKUP_DIRS=(
    "/etc"
    "/home"
    "/var/www"
)

POSTGRES_DATABASES=()
MYSQL_DATABASES=()

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'

TIMESTAMP="$(date +%Y%m%d_%H%M%S)_$$"

RUN_DIR="$BACKUP_ROOT/backup_$TIMESTAMP"
LOG_FILE="$LOG_DIR/backup.log"
MANIFEST="$RUN_DIR/manifest.txt"

SUCCESS=false
INITIALIZED=false

# ============================================
# Logging
# ============================================

log() {
    local level="$1"
    shift

    local color="$NC"

    case "$level" in
        INFO) color="$BLUE" ;;
        SUCCESS) color="$GREEN" ;;
        WARNING) color="$YELLOW" ;;
        ERROR) color="$RED" ;;
    esac

    local message
    message="[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $*"

    if [[ "$INITIALIZED" == true ]]; then
        printf '%s\n' "$message" >> "$LOG_FILE"
    fi

    printf '%b%s%b\n' "$color" "$message" "$NC"
}

# ============================================
# Initialization
# ============================================

initialize() {
    mkdir -p "$BACKUP_ROOT" "$LOG_DIR"

    chmod 700 "$BACKUP_ROOT" "$LOG_DIR"

    touch "$LOG_FILE"
    chmod 600 "$LOG_FILE"

    mkdir "$RUN_DIR"
    chmod 700 "$RUN_DIR"

    INITIALIZED=true

    log INFO "Backup system initialized."
}

# ============================================
# Error Handling
# ============================================

send_failure_email() {
    local message="$1"

    if [[ -z "$EMAIL" ]]; then
        return 0
    fi

    if ! command -v mail >/dev/null 2>&1; then
        log WARNING "Email notification unavailable."
        return 0
    fi

    if ! printf '%s\n' "$message" |
        mail -s "Backup Failed: $(hostname)" "$EMAIL"; then
        log WARNING "Failed to send email notification."
    fi
}

on_error() {
    local exit_code="$1"
    local line="$2"

    trap - ERR

    log ERROR "Backup failed at line $line."
    log ERROR "Exit code: $exit_code"

    send_failure_email \
        "Backup failed on $(hostname) at line $line."

    exit "$exit_code"
}

cleanup() {
    local exit_code="$?"

    trap - EXIT

    if [[ "$SUCCESS" != true && -d "$RUN_DIR" ]]; then
        rm -rf -- "$RUN_DIR"
        log WARNING "Incomplete backup removed."
    fi

    exit "$exit_code"
}

trap 'on_error "$?" "$LINENO"' ERR
trap cleanup EXIT

# ============================================
# Dependency Checks
# ============================================

check_dependencies() {
    local dependencies=(
        tar
        gzip
        df
        du
        find
        sha256sum
        awk
        sort
    )

    local command_name

    for command_name in "${dependencies[@]}"; do
        if ! command -v "$command_name" >/dev/null 2>&1; then
            log ERROR "Missing dependency: $command_name"
            return 1
        fi
    done

    if (( ${#POSTGRES_DATABASES[@]} > 0 )); then
        if ! command -v pg_dump >/dev/null 2>&1; then
            log ERROR "pg_dump is not installed."
            return 1
        fi
    fi

    if (( ${#MYSQL_DATABASES[@]} > 0 )); then
        if ! command -v mysqldump >/dev/null 2>&1; then
            log ERROR "mysqldump is not installed."
            return 1
        fi
    fi

    log SUCCESS "All required dependencies are available."
}

# ============================================
# Disk Space
# ============================================

check_disk_space() {
    local required=0
    local size
    local available
    local directory

    for directory in "${BACKUP_DIRS[@]}"; do
        if [[ -d "$directory" ]]; then
            size="$(du -sk "$directory" | awk '{print $1}')"
            required=$((required + size))
        fi
    done

    available="$(df -Pk "$BACKUP_ROOT" |
        awk 'NR == 2 {print $4}')"

    # Conservative estimate for file backups.
    # Database dumps require additional free space.
    required=$((required * 2))

    log INFO "Estimated required space: $required KB"
    log INFO "Available space: $available KB"

    if (( available < required )); then
        log ERROR "Insufficient disk space."
        return 1
    fi

    log SUCCESS "Disk space check passed."
}

# ============================================
# Manifest
# ============================================

create_manifest() {
    {
        echo "Automated Backup Manifest"
        echo "========================="
        echo "Date: $(date -Is)"
        echo "Hostname: $(hostname)"
        echo "Backup ID: $TIMESTAMP"
        echo
        echo "Backup Files:"
    } > "$MANIFEST"

    log INFO "Manifest created."
}

record_backup() {
    local file="$1"

    {
        echo
        echo "File: $(basename "$file")"
        echo "Size: $(du -h "$file" | awk '{print $1}')"
        echo "SHA256: $(sha256sum "$file")"
    } >> "$MANIFEST"
}

# ============================================
# File Backups
# ============================================

backup_files() {
    local directory
    local name
    local archive

    log INFO "Starting directory backups."

    for directory in "${BACKUP_DIRS[@]}"; do

        if [[ ! -d "$directory" ]]; then
            log WARNING "Directory not found: $directory"
            continue
        fi

        name="${directory#/}"
        name="${name//\//_}"

        archive="$RUN_DIR/${name}.tar.gz"

        log INFO "Backing up $directory"

        tar -czf "$archive" \
            -C / \
            "${directory#/}"

        record_backup "$archive"

        log SUCCESS "Backup created: $archive"
    done
}

# ============================================
# PostgreSQL Backups
# ============================================

backup_postgres() {
    local database
    local output

    if (( ${#POSTGRES_DATABASES[@]} == 0 )); then
        log INFO "No PostgreSQL databases configured."
        return 0
    fi

    for database in "${POSTGRES_DATABASES[@]}"; do

        output="$RUN_DIR/postgres_${database}.sql.gz"

        log INFO "Backing up PostgreSQL: $database"

        pg_dump --dbname="$database" |
            gzip > "$output"

        record_backup "$output"

        log SUCCESS "PostgreSQL backup completed."
    done
}

# ============================================
# MySQL Backups
# ============================================

backup_mysql() {
    local database
    local output

    if (( ${#MYSQL_DATABASES[@]} == 0 )); then
        log INFO "No MySQL databases configured."
        return 0
    fi

    for database in "${MYSQL_DATABASES[@]}"; do

        output="$RUN_DIR/mysql_${database}.sql.gz"

        log INFO "Backing up MySQL: $database"

        mysqldump \
            --single-transaction \
            --routines \
            --triggers \
            --databases "$database" |
            gzip > "$output"

        record_backup "$output"

        log SUCCESS "MySQL backup completed."
    done
}

# ============================================
# Backup Rotation
# ============================================

rotate_backups() {
    local -a backups=()
    local count
    local index

    log INFO "Checking backup retention."

    mapfile -t backups < <(
        find "$BACKUP_ROOT" \
            -mindepth 1 \
            -maxdepth 1 \
            -type d \
            -name 'backup_*' |
            sort -r
    )

    count="${#backups[@]}"

    if (( count <= RETENTION )); then
        log INFO "No old backups to remove."
        return 0
    fi

    for ((index=RETENTION; index<count; index++)); do

        log WARNING "Removing: ${backups[index]}"

        rm -rf -- "${backups[index]}"
    done

    log SUCCESS "Backup rotation completed."
}

# ============================================
# Main
# ============================================

main() {
    if [[ ! "$RETENTION" =~ ^[1-9][0-9]*$ ]]; then
        log ERROR "RETENTION must be a positive integer."
        return 1
    fi

    initialize

    log INFO "=================================="
    log INFO "Automated Backup Started"
    log INFO "=================================="

    check_dependencies

    check_disk_space

    create_manifest

    backup_files

    backup_postgres

    backup_mysql

    echo "Status: SUCCESS" >> "$MANIFEST"

    SUCCESS=true

    rotate_backups

    log SUCCESS "=================================="
    log SUCCESS "Backup completed successfully!"
    log SUCCESS "Location: $RUN_DIR"
    log SUCCESS "=================================="
}

main "$@"
