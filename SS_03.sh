#Write a script to compare three numbers and print the largest one.
#Author Name : Tirth Patel
#Created Date : 20 Jan,2025
#File Name : SS_03.sh

#------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Function to check if a value is a valid integer
is_valid_integer() {
    if ! [[ "$1" =~ ^[+-]?[0-9]+$ ]]; then
        echo "$1 is not a valid integer."
        exit 1
    fi
}

# Function to check if a value contains invalid characters
is_invalid_number() {
    if [ -z "$1" ] || [[ "$1" =~ ^[0-9]+.*[^0-9]$ ]]; then
        echo "No.1 is invalid."
        exit 1
    fi
}

# Function to find the largest number
find_largest_number() {
    num1=$1
    num2=$2
    num3=$3

    # Compare using integer comparison
    if (( num1 >= num2 )) && (( num1 >= num3 )); then
        echo "The largest number is $num1"
    elif (( num2 >= num1 )) && (( num2 >= num3 )); then
        echo "The largest number is $num2"
    else
        echo "The largest number is $num3"
    fi
}

# Prompt the user for three numbers
echo "Enter the first number: "
read -r num1

echo "Enter the second number: "
read -r num2

echo "Enter the third number: "
read -r num3

# Check if any number ends with invalid characters (e.g., 10a)
is_invalid_number "$num1"
is_invalid_number "$num2"
is_invalid_number "$num3"

# Check if all three are floating-point values (numbers with a fractional part)
if [[ "$num1" =~ ^-?[0-9]+\.[0-9]+$ ]] && [[ "$num2" =~ ^-?[0-9]+\.[0-9]+$ ]] && [[ "$num3" =~ ^-?[0-9]+\.[0-9]+$ ]]; then
    echo "\\"
    exit 1
fi


# Check if any number is too large (greater than 10 digits)
if [ ${#num1} -gt 10 ] || [ ${#num2} -gt 10 ] || [ ${#num3} -gt 10 ]; then
    echo "Cannot process large values (greater than 10 digits)."
    exit 1
fi

# Validate each number to ensure it's an integer
is_valid_integer "$num1"
is_valid_integer "$num2"
is_valid_integer "$num3"

# Call the function to find the largest number
find_largest_number "$num1" "$num2" "$num3"
