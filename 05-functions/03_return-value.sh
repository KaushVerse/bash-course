#!/usr/bin/env bash
# ------------------------------------------------
# File: 03-return-values.sh
# Topic: Bash Functions - Return Values Deep Dive
# ------------------------------------------------

set -euo pipefail

echo "🔁 Bash Function Return Values Demo"
echo "-----------------------------------"

# ------------------------------------------------
# 1️⃣ return keyword (EXIT STATUS only)
# ------------------------------------------------
is_file_exists() {
  local file=$1

  if [ -f "$file" ]; then
    return 0   # success
  else
    return 1   # failure
  fi
}

is_file_exists "test.txt"
if [ $? -eq 0 ]; then
  echo "✅ File exists"
else
  echo "❌ File does not exist"
fi

echo "-----------------------------------"

# ------------------------------------------------
# 2️⃣ echo + command substitution (REAL return)
# ------------------------------------------------
sum() {
  local a=$1
  local b=$2
  echo $((a + b))
}

result=$(sum 5 7)
echo "➕ Sum result: $result"

echo "-----------------------------------"

# ------------------------------------------------
# 3️⃣ Multiple values return (space-separated)
# ------------------------------------------------
get_user_info() {
  local user="admin"
  local role="superuser"
  echo "$user $role"
}

read USER ROLE <<< "$(get_user_info)"
echo "👤 User: $USER"
echo "🛡 Role: $ROLE"

echo "-----------------------------------"

# ------------------------------------------------
# 4️⃣ Return JSON-like string (common in DevOps)
# ------------------------------------------------
get_health_status() {
  echo '{"status":"ok","uptime":"24h","version":"1.2.3"}'
}

health=$(get_health_status)
echo "📊 Health response: $health"

echo "-----------------------------------"

# ------------------------------------------------
# 5️⃣ Return via global variable (AVOID if possible)
# ------------------------------------------------
GLOBAL_RESULT=""

dangerous_sum() {
  GLOBAL_RESULT=$(($1 + $2))
}

dangerous_sum 3 4
echo "⚠️ Global result: $GLOBAL_RESULT"

echo "-----------------------------------"

# ------------------------------------------------
# 6️⃣ Combined return: data + exit status (BEST)
# ------------------------------------------------
divide() {
  local a=$1
  local b=$2

  if [ "$b" -eq 0 ]; then
    echo "division_by_zero"
    return 1
  fi

  echo $((a / b))
  return 0
}

output=$(divide 10 2)
status=$?

if [ $status -eq 0 ]; then
  echo "➗ Division result: $output"
else
  echo "❌ Error: $output"
fi

echo "-----------------------------------"

# ------------------------------------------------
# 7️⃣ Function used inside if directly
# ------------------------------------------------
is_even() {
  (( $1 % 2 == 0 ))
}

if is_even 42; then
  echo "🟢 42 is even"
else
  echo "🔴 42 is odd"
fi

echo "-----------------------------------"

# ------------------------------------------------
# 8️⃣ Silent function (no output, only status)
# ------------------------------------------------
ping_server() {
  ping -c 1 "$1" &>/dev/null
}

if ping_server "google.com"; then
  echo "🌍 Server reachable"
else
  echo "🚫 Server unreachable"
fi

echo "-----------------------------------"
echo "✅ Script completed successfully"