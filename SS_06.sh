#Create a script that checks if a specific process (given as an argument) is running and prints a message if it is not.
#Author : Tirth Patel
#Created Date : 18 Jan,2025
#File name : SS_06.sh

#------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Prompt the user to enter either a process name or a PID
read -p "Enter the process name or PID to check: " input

# Check if the input is empty
if [[ -z "$input" ]]; then
    echo "Invalid input."
    exit 1
fi

# Check if the input is a number (i.e., PID)
if [[ "$input" =~ ^[0-9]+$ ]]; then
    # If input is a PID, check if the process with that PID is running
    if ps aux | awk '{print $2}' | grep -w "$input" > /dev/null
    then
        echo "running process."
    else
        echo "not running process."
    fi
else
# If input is not a number, treat it as a process name
    if pgrep -i "$input" > /dev/null
    then
        echo "running process."
    else
        echo "not running process."
    fi
fi


