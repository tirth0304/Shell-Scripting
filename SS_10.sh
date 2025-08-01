#Create a script that generates a random password of a given length using alphanumeric and special characters.
#Author : Tirth Patel
#Created Date : 20 Jan,2025
#File Name : SS_10.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Check if a length argument is provided
if [ -z "$1" ]; then
  echo "Password length cant be empty."
  exit 1
fi

# Define the length of the password
password_length=$1

if [ -z "password_length" ];then
	echo "password length can't be empty"
	exit 1
fi

# Check if the provided password length is a valid positive integer greater than 0
if ! [[ "$password_length" =~ ^[1-9][0-9]*$ ]]; then
  echo "Invalid input, this is not a valid positive integer and greater than 0."
  exit 1
fi

# Generate a random password using /dev/urandom
# The characters include uppercase, lowercase, digits, and special characters
password=$(tr -dc 'A-Za-z0-9@#$%^&*()_+[]{}|;:,.<>?' < /dev/urandom | head -c $password_length)

# Output the generated password
echo "Generated Password: $password"
