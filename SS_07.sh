#Write a script that adds a new user to the system (requires root privileges) and sets a default password.
#Author : Tirth Patel
#Created Date : 21 Jan,2025
#File name : SS_07.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Check if the script is run with root privileges
if [ $(id -u) -ne 0 ]; then
    echo "run script in root mode."
    exit 1
fi

# Prompt for the username to add
read -p "Enter the username to add: " username

# check for username
if [ -z "$username" ]; then
    echo "username can't be empty."
    exit 1
fi

# Trim leading and trailing spaces
username=$(echo "$username" | sed 's/^[ \t]*//;s/[ \t]*$//')

if getent passwd "$username" > /dev/null 2>&1; then
    echo "User '$username' already exists."
    exit 1
fi

# Validate that the username doesn't contain spaces in between
if [ "$username" == *" "* ]; then
# Invalid if spaces are anywhere in the middle
    if [[ "$username" != "${username// /}" ]]; then
        echo "username can not contains spaces."
        exit 1
    fi
fi

# Check if the username is not empty
if [ -z "$username" ]; then
    echo "Invalid input. Username cannot be empty."
    exit 1
fi

# Default password
default_password="password123"

# Add the new user with the default password
useradd "$username"

# Set the default password for the user
echo "$username:$default_password" | chpasswd

# Inform the user that the user has been added
echo "User '$username' has been added successfully with default password '$default_password'."
