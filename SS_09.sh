#Write a script to search for a given file name recursively in a specified directory and print the full path if found.
#Author : Tirth Patel
#Created Date : 21 Jan,2025
#File name : SS_09.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Prompt user for the file name to search
read -p "Enter the file name to search for: " file_name

# Prompt user for the directory to search
read -p "Enter the directory to search: " dir_path

# Check if file name is empty
if [[ -z "$file_name" ]]; then
    echo "File name cannot be empty!"
    exit 1
fi

# Check if the directory input is empty
if [[ -z "$dir_path" ]]; then
    echo "Directory input cannot be empty!"
    exit 1
fi

# Resolve the absolute path and expand ~
dir_path=$(realpath -q "$dir_path" 2>/dev/null)

# Check if the directory exists
if [[ ! -d "$dir_path" ]]; then
    echo "Directory not found!"
    exit 1
fi

# Search for the file recursively
found_file=$(find "$dir_path" -type f -name "$file_name" 2>/dev/null)

# Check if the file was found
if [[ -z "$found_file" ]]; then
    echo "File '$file_name' not found in directory '$dir_path' or its subdirectories."
    exit 1
else
    echo "Found $file_name at: $found_file"
fi
