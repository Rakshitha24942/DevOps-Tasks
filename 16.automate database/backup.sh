#!/bin/bash

DATABASE="testdb"
BACKUP_DIR="/home/ubuntu/db_backups"
DATE=$(date +"%Y%m%d_%H%M")

sudo mysqldump $DATABASE > $BACKUP_DIR/${DATABASE}_$DATE.sql

# Delete backups older than 7 days
find $BACKUP_DIR -type f -name "*.sql" -mtime +7 -exec rm {} \;
