#!/bin/bash

function greet() {
	echo "Hello World!"
}

greet

# Function with Arguments
add() {
	echo $(($1 + $2))
}

add 10 20

# Exit Status (Return Code)
check_file() {
	if [ -f "$1" ]; then
	 return 0
	else
	 return 1
	fi
}

check_file test.txt

if [ $? -eq 0 ]; then
 echo "File exists"
else
 echo "File Missing"
fi

# Nested Functions
outer() {
	inner() {
		echo "Inside inner"
	}
	inner
}

outer # Bash me inner function global ho jata hai after execution, isiliye avoid karo complex nesting

