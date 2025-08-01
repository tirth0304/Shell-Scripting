#Write a script that takes a directory as input, creates a backup of all .txt files,
#and stores them in a compressed archive with the current date as the filename. (create txt file in your home directory)
#Author : Tirth Patel
#Created Date : 18 Jan,2025
#File name : SS_05.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Prompt for the directory to back up
read -p "Enter directory path to backup: " directory

# Check if the directory exists
if [ ! -d "$directory" ]; then
    echo "The directory $directory does not exist."
    exit 1
fi

# Get the current date in YYYY-MM-DD format
current_date=$(date +%Y-%m-%d)

# Define the backup filename with the current date
backup_filename="backup_${current_date}.tar.gz"

# Find all .txt files and create a tar.gz archive in the home directory
txt_files=$(find "$directory" -type f -name "*.txt")

# Check if any .txt files were found
if [ -z "$txt_files" ]; then
    echo "No .txt files found in the directory."
    exit 1
fi

# Create the tar.gz archive with the found .txt files
tar -czf ~/"$backup_filename" -C "$directory" $txt_files

# Check if the tar command was successful
if [ $? -eq 0 ]; then
    echo "Backup of .txt files from $directory has been created with the filename: ~/$backup_filename"
else
    echo "There was an error creating the backup."
fi
