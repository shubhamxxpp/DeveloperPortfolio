#!/bin/bash
# Author: Shubham Yadav | Roll No: 2601060202 | Class: BCA (AI & Data Science) Sec B
# Description: Creates timestamped tar.gz archives and logs backup status.

# 1. Validate that a source folder argument was passed
if [ -z "$1" ]; then
    echo "Usage: $0 <folder>"
    exit 1
fi
SOURCE_FOLDER="$1"

# 2. Validate that the target directory exists on disk
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Source folder '$SOURCE_FOLDER' does not exist."
    exit 1
fi

# 3. Prepare backup destination directory and timestamped filename
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

# 4. Compress source directory using gzip-compressed tar
tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

# 5. Verify archive creation, report size, and append audit log
if [ $? -eq 0 ]; then
    ARCHIVE_SIZE=$(du -sh "$ARCHIVE_PATH" | cut -f1)
    echo "Backup successful: $ARCHIVE_NAME (Size: $ARCHIVE_SIZE)"
    echo "[$TIMESTAMP] SUCCESS | Archive: $ARCHIVE_NAME | Size: $ARCHIVE_SIZE | Source: $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup archive creation failed."
    echo "[$TIMESTAMP] FAILURE | Source: $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
