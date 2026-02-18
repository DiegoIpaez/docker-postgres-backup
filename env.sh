#!/bin/bash

set -a
source .env
set +a

REQUIRED_VARS=(DOCKER_CONTAINER DB_NAME DB_USER DB_PASSWORD BACKUP_DIR)
for var in "${REQUIRED_VARS[@]}"; do
  if [ -z "${!var}" ]; then
    echo "Missing environment variable: $var. Please check your .env file."
    exit 1
  fi
done
