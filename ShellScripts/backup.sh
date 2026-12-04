#!/bin/bash
# Author: Shivanjal Gupta

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$backup_dir"

timestamp=$(date +%Y-%m-%d_%H-%M-%S)

filename="backup_$timestamp.tar.gz"

if tar -czf "$backup_dir/$filename" -C "$1" .; then
    echo "Backup created successfully."
    echo "Filename: $filename"
    echo "Size: $(du -h "$backup_dir/$filename" | cut -f1)"
    echo "$timestamp - Backup successful: $filename" >> "$backup_dir/backup.log"
else
    echo "Backup failed."
    echo "$timestamp - Backup failed" >> "$backup_dir/backup.log"
    exit 1
fi
