#!/bin/bash

# Step 1: Input check
if [ $# -ne 1 ]; then
    echo "Please provide 1 number as argument"
    exit 1
fi

num=$1

# Step 2: Divisibility check
if (( num % 15 == 0 )); then
    echo "tomcat"
elif (( num % 3 == 0 )); then
    echo "tom"
elif (( num % 5 == 0 )); then
    echo "cat"
else
    echo "Number is $num"
fi