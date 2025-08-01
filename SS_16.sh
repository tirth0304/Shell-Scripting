#Write a script to  Read the Kernel log file to find the kernel panic , segmentation fault messages with full line with timestamp.
#Author : Tirth Patel
#Created date : 27 Jan,2025
#File name : SS_16.sh

#---------------------------------------------------------------------------------------------------------------------------------

# Prompt the user for two search terms
echo -n "Enter the first search term: "
read search_term1

echo -n "Enter the second search term: "
read search_term2

# Define the kernel log file location
log_file="/var/log/kern.log"

# Check if the kernel log file exists
if [ ! -f "$log_file" ]; then
    echo "Kernel log file not found!"
    exit 1
fi

# Check if both search terms have been entered
if [ -z "$search_term1" ] || [ -z "$search_term2" ]; then
    echo "Both search terms must be provided!"
    exit 1
fi

# Search for either of the two terms in the kernel log file
echo "Searching for '$search_term1' or '$search_term2' messages..."

# Use grep to find matching lines (case-insensitive search for both terms)
grep -i -E "$search_term1|$search_term2" "$log_file" | while read -r line
do
    echo "$line"
done

