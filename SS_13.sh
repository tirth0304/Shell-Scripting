#User Login Tracker : Create a script that tracks and logs user logins and logout events, appending the data to a log file. 
#Author Name : Tirth Patel
#Created Date : 23 Jan,2025
#File name : SS_13.sh

#------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
#prompt user for the log file path
echo -n "Enter the log file path:"
read log_file

#validate input
if [ -z "$log_file" ]; then
   echo "log file path cannot be empty."
   exit 1
fi

#expand ~ to the user's home directory
log_file=$(eval echo "$log_file")

#get the directory of the log file
dir_path=$(dirname "$log_file")

#check if the directory exists
if [ ! -d "$dir_path" ]; then
    echo "Invalid file path."
    exit 1
fi
#check if file has the correct extension
if [[ "$log_file" != *.log ]]; then
   echo "Enter valid file type."
   exit 1
fi

#track and log user login/logout events
who >> "$log_file"
echo "---" >> "$log_file"

if [ $? -eq 0 ]; then
    echo "user login/logout tracking complete. Data saved to $log_file"
else

   echo "failed to track user login/logout events"
   exit 1
fi
