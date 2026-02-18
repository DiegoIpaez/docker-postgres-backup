#!/bin/bash

source ./logger.sh
source ./env.sh

main() {
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
FILE="$BACKUP_DIR/backup_$DATE.sql"

log_info "Starting backup of database '$DB_NAME' from container '$DOCKER_CONTAINER'..."
log_info "File: $FILE"

mkdir -p "$BACKUP_DIR"

docker exec -e PGPASSWORD="$DB_PASSWORD" "$DOCKER_CONTAINER" \
  pg_dump -U "$DB_USER" -d "$DB_NAME" > "$FILE"

if [ $? -eq 0 ]; then
  log_success "Backup finished successfully."
else
  log_error "Backup failed."
  exit 1
fi
}

main "$@"
