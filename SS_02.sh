#Create a script that checks if a given number is even or odd.(Take User Input)
#Author : Tirth Patel
#Created date: 17 Jan,2025
#file name : SS_02.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Enter a number
echo "Enter a number"
read num

# Check this number is valid or not?
if ! [[ "$num" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Please enter a valid number."
  exit 1
fi

# Check if the number is a float
if [[ "$num" =~ \.[0-9]+$ ]]; then
  echo "float is not a valid number."
  exit 1
fi

#Convert the number to an integer
int_num=${num%.*}

#Check this number is even
if (( int_num % 2 == 0 ));then
  echo "$num is even"
else
  echo "$num is odd"
fi
