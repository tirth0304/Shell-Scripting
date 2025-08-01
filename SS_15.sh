#File Globing
#Author : Tirth Patel
#Created Date : 23 Jan,2025
#File name : SS_15.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Taking input from the user
read -p "Enter Linux Username: " username
read -p "Enter GID: " GID
read -p "Enter Firstname: " firstname
read -p "Enter Task ID: " taskid

# Check if any input is empty
if [[ -z "$username" || -z "$GID" || -z "$firstname" || -z "$taskid" ]]; then
  echo "All inputs are required."
  exit 1
fi

# Validate if GID is exactly 6 characters long
if [[ ${#GID} -ne 6 ]]; then
  echo "Invalid GID."
  exit 1
fi

# Check if taskid contains spaces
if [[ "$taskid" =~ \  ]]; then
  echo "Space not allowed in Task ID."
  exit 1
fi

# Define the main directory name
main_directory="${firstname}_${GID}_${username}_${taskid}"

# Create the main directory if it doesn't already exist
if [ ! -d "$main_directory" ]; then
    mkdir "$main_directory"
    echo "Main directory '$main_directory' created."
else
    echo "Main directory already exists."
fi

# End of the script
echo "Directory structure creation complete."
