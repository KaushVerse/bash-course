#!/usr/bin/env bash
# ---------------------------------------------
# File: 02-functions-arguments.sh
# Topic: Bash Functions - Arguments Deep Dive
# ---------------------------------------------

set -euo pipefail

echo "🚀 Bash Function Arguments Demo"
echo "--------------------------------"

# ---------------------------------------------
# 1️⃣ Basic arguments ($1, $2, ...)
# ---------------------------------------------
greet() {
  echo "👋 Hello, $1!"
}

greet "Chhotu"

echo "--------------------------------"

# ---------------------------------------------
# 2️⃣ Multiple arguments
# ---------------------------------------------
add() {
  local a=$1
  local b=$2
  echo "➕ Sum of $a and $b is: $((a + b))"
}

add 10 20

echo "--------------------------------"

# ---------------------------------------------
# 3️⃣ Total arguments ($#)
# ---------------------------------------------
count_args() {
  echo "📦 Total arguments passed: $#"
}

count_args a b c d

echo "--------------------------------"

# ---------------------------------------------
# 4️⃣ All arguments ($@ vs $*)
# ---------------------------------------------
print_args_at() {
  echo "🔁 Using \"\$@\" (recommended):"
  for arg in "$@"; do
    echo " - $arg"
  done
}

print_args_star() {
  echo "⚠️ Using \"\$*\" (all args as one string):"
  for arg in "$*"; do
    echo " - $arg"
  done
}

print_args_at "node" "express js" "mongodb"
print_args_star "node" "express js" "mongodb"

echo "--------------------------------"

# ---------------------------------------------
# 5️⃣ Default value if argument missing
# ---------------------------------------------
deploy() {
  local env=${1:-dev}
  local version=${2:-latest}

  echo "🚀 Deploying version '$version' to '$env' environment"
}

deploy
deploy prod
deploy staging v2.3.1

echo "--------------------------------"

# ---------------------------------------------
# 6️⃣ Shift arguments
# ---------------------------------------------
process_tasks() {
  echo "🛠 Processing tasks:"
  while [ $# -gt 0 ]; do
    echo " - Task: $1"
    shift
  done
}

process_tasks build test deploy notify

echo "--------------------------------"

# ---------------------------------------------
# 7️⃣ Validate number of arguments
# ---------------------------------------------
login() {
  if [ $# -ne 2 ]; then
    echo "❌ Usage: login <username> <password>"
    return 1
  fi

  echo "🔐 Login successful for user: $1"
}

login admin secret123 || true

echo "--------------------------------"

# ---------------------------------------------
# 8️⃣ Return value via echo (best practice)
# ---------------------------------------------
multiply() {
  echo $(($1 * $2))
}

result=$(multiply 6 7)
echo "✖️ Result from function: $result"

echo "--------------------------------"
echo "✅ Script finished successfully"

