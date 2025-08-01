#Write script which takes .c file as input and checks whether coding standards are applied .
#Author : Tirth Patel
#Created Date : 23 Jan,2025
#File name : SS_18.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Check if file argument is provided
if [ $# -ne 1 ]; then
    echo "File not Provided."
    exit 1
fi

# Get the file path from input argument
file="$1"

# Check if the file exists and is a .c file
if [ ! -f "$file" ] || [[ "$file" != *.c ]]; then
    echo "Please provide a valid .c file."
    exit 1
fi

# Check if the file is empty
if [ ! -s "$file" ]; then
    echo "C file can't be empty."
    exit 1
fi

# Initialize flag to check all standards
coding_standard_applied=true

# Check for the presence of each coding standard

# Check for #Que
if ! grep -q "#Que" "$file"; then
    echo "Coding standard missing: #Que"
    coding_standard_applied=false
fi

# Check for #Author name
if ! grep -q "#Author" "$file"; then
    echo "Coding standard missing: #Author name"
    coding_standard_applied=false
fi

# Check for #Created date
if ! grep -q "#Created" "$file"; then
    echo "Coding standard missing: #Created date"
    coding_standard_applied=false
fi

# Check for #File name
if ! grep -q "#File" "$file"; then
    echo "Coding standard missing: #File name"
    coding_standard_applied=false
fi

# Output result based on the flags
if $coding_standard_applied; then
    echo "Coding standards are applied."
else
    echo "Coding standards are not applied."
fi
