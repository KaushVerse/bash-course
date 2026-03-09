#!/bin/bash

# 🔹 Basic variable
name="Chhotu"
age=25

# 🔹 Using variables
echo "Name: $name"
echo "Age: $age"

# 🔹 Command substitution
current_date=$(date)
echo "Today is: $current_date"

# 🔹 Arithmetic variables
a=10
b=20
sum=$((a + b))
echo "Sum: $sum"

# 🔹 Read-only variable
readonly country="India"
echo "Country: $country"

# 🔹 Environment variable
export PROJECT="BashLearning"
echo "Project: $PROJECT"

# 🔹 Unset variable
temp="delete me"
unset temp

# 🔹 Default value
echo "City: ${city:-NotDefined}"

echo "Script completed"

