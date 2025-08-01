#Write a script to count the number of occurrences of each word in a given text file, sorted by frequency.
#Author Name : Tirth Patel
#Created Date : 23 Jan,2025
#File Name : SS_14.sh

#------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
#prompt for the file path
read -p "enter the text file path : " file_path

#check if the input is empty
if [ -z "$file_path" ]; then
   echo "file path can not empty"
   exit 1
fi

#expand ~ to the user's home directory
file_path=$(eval echo "$file_path")

#check if the file has a .txt extension
if [[ "$file_path" != *.txt ]]; then
   echo "only .txt files are allowed."
   exit 1
fi

#check if the file exist and is readable
if [[ ! -e "$file_path" ]]; then
   echo "file does not exist"
   exit 1
elif [ ! -r "$file_path" ]; then
     echo "can not read the file.permission denied."
     exit 1
fi

#check if the file is empty
if [ ! -s "$file_path" ]; then
   echo "file is empty"
   exit 1
fi


#perform word frequency analysis
echo "word frequency analysis:"
tr -c 'a-zA-Z' '[\n*]' < "$file_path" | \
tr '[:upper:]' '[:lower:]' | \
sort | \
uniq -c | \
sort -nr | \
awk '{print $2 " - " $1 " occurrences"}'

exit 1

