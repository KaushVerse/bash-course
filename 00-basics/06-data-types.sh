#!/bin/bash

# 🔹 STRING
name="Chhotu"
echo "Name: $name"

# 🔹 INTEGER (Arithmetic context)
age=25
echo "Age next year: $((age + 1))"

# 🔹 FLOAT (bc required)
pi=3.14
area=$(echo "$pi * 10 * 10" | bc)
echo "Area: $area"

# 🔹 BOOLEAN (simulation)
is_admin=true

if [ "$is_admin" = true ]; then
  echo "Admin access granted"
else
  echo "User access"
fi

# 🔹 ARRAY
colors=("red" "green" "blue")
echo "First color: ${colors[0]}"
echo "All colors: ${colors[@]}"

# 🔹 ASSOCIATIVE ARRAY (Key-Value)
declare -A user
user[name]="Chhotu"
user[role]="Engineer"
echo "User Name: ${user[name]}"
echo "User Role: ${user[role]}"

# 🔹 NULL / EMPTY
empty=""
if [ -z "$empty" ]; then
  echo "Empty variable detected"
fi

# 🔹 CONSTANT (Readonly)
readonly SITE="kaushverse.dev"
echo "Site: $SITE"

echo "Data types demo completed"

