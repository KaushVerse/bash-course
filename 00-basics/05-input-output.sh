#!/bin/bash

# 🔹 Basic Output
echo "===== Bash Input / Output Demo ====="

# 🔹 User Input (single)
read -p "Enter your name: " name
echo "Hello, $name 👋"

# 🔹 User Input (silent – password)
read -sp "Enter password: " password
echo
echo "Password captured securely 🔐"

# 🔹 Multiple inputs
read -p "Enter age and city: " age city
echo "Age: $age | City: $city"

# 🔹 Default value
read -p "Enter country [India]: " country
country=${country:-India}
echo "Country: $country"

# 🔹 Input with timeout
read -t 5 -p "Enter favorite shell (5s): " shell
echo "Shell: ${shell:-No input}"

# 🔹 File Output (overwrite)
echo "User: $name" > output.txt

# 🔹 File Output (append)
echo "City: $city" >> output.txt

# 🔹 Read from file
echo "---- File Content ----"
cat < output.txt

# 🔹 Pipe example
ls | wc -l

# 🔹 Error output
ls /invalid_path 2> error.log

echo "Script completed"

