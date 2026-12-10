#!/bin/bash
echo "enter first value:"
read num1
echo "enter number2:"
read num2
echo "enter third value:"
read num3
list=("$num1 $num2 $num3")
for number in $list; do
	echo "$number"
	sleep 1
done 
