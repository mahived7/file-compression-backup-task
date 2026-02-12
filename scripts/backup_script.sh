#!/bin/bash

# Configuration
SOURCE_DIR="$HOME/backup_demo"
BACKUP_DIR="$HOME/backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="backup_$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

# Create backup directory
mkdir -p $BACKUP_DIR

# Log function
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a $LOG_FILE
}

# Start backup
log_message "======================================"
log_message "Starting backup process"
log_message "======================================"

# Create backup
log_message "Creating backup: $BACKUP_NAME"
tar -czf "$BACKUP_DIR/$BACKUP_NAME" \
    -C $SOURCE_DIR \
    documents/ photos/ scripts/ configs/

# Check if successful
if [ $? -eq 0 ]; then
    BACKUP_SIZE=$(du -h "$BACKUP_DIR/$BACKUP_NAME" | cut -f1)
    log_message "✓ Backup created successfully"
    log_message "✓ Backup size: $BACKUP_SIZE"
    log_message "✓ Location: $BACKUP_DIR/$BACKUP_NAME"
else
    log_message "✗ Backup failed!"
    exit 1
fi

# Keep only last 5 backups
log_message "Cleaning old backups..."
cd $BACKUP_DIR
ls -t backup_*.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm
REMAINING=$(ls -1 backup_*.tar.gz 2>/dev/null | wc -l)
log_message "✓ Kept $REMAINING most recent backups"

# Summary
log_message "======================================"
log_message "Backup completed successfully!"
log_message "======================================"

# List all backups
log_message "Available backups:"
ls -lh $BACKUP_DIR/backup_*.tar.gz 2>/dev/null | tee -a $LOG_FILE
