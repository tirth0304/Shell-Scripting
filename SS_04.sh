#Write a script to check if a given string is a palindrome.
#Author : Tirth Patel
#Created Dte: 17 Jan,2025
#file name : SS_04.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Prompt the user to enter a string
read -p "Enter a string: " input


if [ -z "$input" ]; then
    echo "this is an empty string."
    exit 1
fi

if [[ "$input" =~ ^[[:space:]]+$ ]]; then
        echo "can not enter empty string."
        exit 1
fi


# Remove spaces from the input string and converting uppercase to lowercase
input_no_space=$(echo "$input" | tr -d ' ' | tr '[:upper:]' '[:lower:]')


# Reverse the string
reversed=$(echo "$input_no_space" | rev)

# Check if the input and reversed strings are the same
if [ "$input_no_space" == "$reversed" ]; then
    echo "The string '$input' is a palindrome."
else
    echo "The string '$input' is not a palindrome."
fi
