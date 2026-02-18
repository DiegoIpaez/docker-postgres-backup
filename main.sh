#!/bin/bash

# Load .env
set -a
source .env
set +a

if [ -z "$DOCKER_CONTAINER" ] || [ -z "$DB_NAME" ] || [ -z "$DB_USER" ] || [ -z "$DB_PASSWORD" ]; then
  echo "Missing environment variables. Please check your .env file."
  exit 1
fi

mkdir -p "$BACKUP_DIR"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
FILE="$BACKUP_DIR/backup_$DATE.sql"

echo "Starting backup of database '$DB_NAME' from container '$DOCKER_CONTAINER'..."
echo "File: $FILE"

docker exec -e PGPASSWORD=$DB_PASSWORD $DOCKER_CONTAINER \
  pg_dump -U $DB_USER -d $DB_NAME > "$FILE"

echo "Backup finished."
