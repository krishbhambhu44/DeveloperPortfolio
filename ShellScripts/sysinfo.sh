#!/bin/bash

# Author: Krish Bhambhu

# Check whether source folder was provided
if [ -z "$1" ]; then
    echo "Error: Please provide a source folder."
    echo "Usage: ./ShellScripts/backup.sh <source-folder>"
    exit 1
fi

# Check whether source folder exists
if [ ! -d "$1" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

# Create backup directory
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

# Generate timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
backup_file="$backup_dir/backup_$timestamp.tar.gz"

# Create compressed backup
if tar -czf "$backup_file" -C "$(dirname "$1")" "$(basename "$1")"; then
    size=$(du -h "$backup_file" | cut -f1)

    echo "Backup created successfully!"
    echo "Backup file: $backup_file"
    echo "Backup size: $size"

    echo "$timestamp - SUCCESS - $backup_file - Size: $size" >> "$backup_dir/backup.log"
else
    echo "Error: Backup failed."
    echo "$timestamp - FAILED - $1" >> "$backup_dir/backup.log"
    exit 1
fi