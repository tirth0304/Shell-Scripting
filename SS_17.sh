#Generate the log file for any c program.
#Author : Tirth Patel
#Created Date : 29 Jan,2025
#File name : SS_17.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
# Ensure a C program file is provided
if [[ -z "$1" ]]; then
  echo "Input can't be empty."
  exit 1
fi

# Input: C program file
c_program=$1

# Check if the file has a .c extension
if [[ ! "$c_program" =~ \.c$ ]]; then
  echo "Error: The provided file must have a .c extension."
  exit 1
fi

# Check if the file exists
if [[ ! -f "$c_program" ]]; then
  echo "Error: File $c_program does not exist."
  exit 1
fi

# Check if the file is empty
if [[ ! -s "$c_program" ]]; then
  echo "The provided file '$c_program' is empty."
  exit 1
fi

# Output log file
log_file="log_file.txt"

# Compile the C program
gcc "$c_program" -o program

# Check if the compilation was successful
if [[ $? -ne 0 ]]; then
  echo "Compilation failed. Please check your C program for errors."
  exit 1
fi

# Run the compiled program and redirect both stdout and stderr to the log file
./program > "$log_file" 2>&1

# Check if the program ran successfully
if [[ $? -eq 0 ]]; then
  echo "Program executed successfully. Output is saved in $log_file."
else
  echo "Program execution failed. Check $log_file for details."
fi
