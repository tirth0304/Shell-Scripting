#Write a script to take two numbers as input and perform addition, subtraction, multiplication, and division
#Author : Tirth Patel
#Created date: 17 Jan,2025
#file name : SS_01.sh

#---------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash
#Define a thresold for large numbers
threshold=100000000000000000000

#enter the first number using echo,read
echo "Enter the 1s number:"
read num1

#enter the second number using echo,read
echo "Enter the 2s number:"
read num2

#Check if num1 is valid numbers
if ! [[ "$num1" =~ ^-?[0-9]+$ ]]; then
  echo "Num1 is not valid numbers."
  exit 1
fi

#Check if num2 is valid numbers
if ! [[ "$num2" =~ ^-?[0-9]+$ ]]; then
  echo "Num2 is not valid numbers."
  exit 1
fi

#perform the addition
sum=$((num1+num2))

#perform the substraction
diff=$((num1-num2))

#perform the multiplication
pro=$((num1*num2))

#perform the division
if [ $num2 -eq 0 ];then
    division="Undefined (cannot divide by zero)"
    else
    division=$(echo "scale=2; $num1/$num2" | bc )
fi

#output all the results
echo "Addition: $num1 + $num2 = $sum"
echo "Substraction : $num1 - $num2 = $diff"
echo "Multiplication : $num1 * $num2 = $pro"
echo "Division : $num1 / $num2 = $division"
