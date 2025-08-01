#Directory Size Check Create a script that checks the size of a specified directory and warns if it exceeds a certain limit (e.g., 100MB). 
#Author : Tirth Patel
#Created Date : 21 Jan,2025
#File name : SS_08.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Size limit in MB
LIMIT=100

# Prompt user for directory path
read -p "Enter the directory path to check: " dir_path

if [[ "$dir_path" == "/dev/null" ]];then
	echo "Permission denied"
	exit 1
fi
# Resolve the absolute path and expand ~
dir_path=$(realpath -q "$dir_path" 2>/dev/null)


# Check if it is a directory
if [[ ! -d "$dir_path" ]]; then
    echo "Directory not found!"
    exit 1
fi

# Check if the directory is readable
if [[ ! -r "$dir_path" ]]; then
    echo "Permission denied!"
    exit 1
fi

# Calculate the directory size in MB
dir_size=$(du -sm "$dir_path" 2>/dev/null | awk '{print $1}')

# Check if the directory size exceeds the limit
if [[ "$dir_size" -gt "$LIMIT" ]]; then
    echo "The size of the directory $dir_path is ${dir_size}MB. The size exceeds the ${LIMIT}MB limit!"
else
    echo "The size of the directory $dir_path is ${dir_size}MB. The size is within the ${LIMIT}MB limit."
fi
