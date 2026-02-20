#!/bin/bash

# q4_backup.sh
# Automated backup with timestamp

read -p "Enter source directory: " source
read -p "Enter destination directory: " destination

if [ ! -d "$source" ]; then
    echo "Source directory does not exist!"
    exit 1
fi

mkdir -p "$destination"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_name="backup_$timestamp.tar.gz"

tar -czf "$destination/$backup_name" "$source"

if [ $? -eq 0 ]; then
    echo "Backup successful: $destination/$backup_name"
else
    echo "Backup failed!"
fi
