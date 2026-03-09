#!/bin/bash

# if [$a -eq $b]   ❌  # space missing
# if [ $a -eq$b ]  ❌  # space missing

a=10
b=10

if [ $a -eq $b ]
then 
	echo "A & B are equal"
else
	echo "NOT Equal"
fi
