#!/bin/bash

# AWS Automated Linux Backup System
# Project status: Initial draft – Not tested

SOURCE_DIR="$HOME/company-data"
BACKUP_DIR="$HOME/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$BACKUP_DIR"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Source directory does not exist: $SOURCE_DIR"
    exit 1
fi

tar -czf "$BACKUP_DIR/backup-$DATE.tar.gz" -C "$SOURCE_DIR" .

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
else
    echo "Backup failed!"
    exit 1
fi
