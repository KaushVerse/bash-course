#!/usr/bin/env bash
# ------------------------------------------------
# File: 04-scope-local-global.sh
# Topic: Bash Variable Scope (Global vs Local)
# ------------------------------------------------

set -euo pipefail

echo "🧠 Bash Variable Scope Demo"
echo "-----------------------------------"

# ------------------------------------------------
# 1️⃣ Global Variable (Accessible everywhere)
# ------------------------------------------------
APP_NAME="MyCoolApp"

print_app_name() {
  echo "📦 App Name (inside function): $APP_NAME"
}

print_app_name
echo "📦 App Name (outside function): $APP_NAME"

echo "-----------------------------------"

# ------------------------------------------------
# 2️⃣ Global variable modified inside function (DANGER)
# ------------------------------------------------
COUNT=10

increment_count() {
  COUNT=$((COUNT + 1))
}

echo "Before increment: $COUNT"
increment_count
echo "After increment:  $COUNT ⚠️"

echo "-----------------------------------"

# ------------------------------------------------
# 3️⃣ Local variable (SAFE & RECOMMENDED)
# ------------------------------------------------
safe_increment() {
  local count=10
  count=$((count + 1))
  echo "✅ Local count inside function: $count"
}

safe_increment

# Variable does NOT exist outside
if [ -z "${count:-}" ]; then
  echo "🛡 Local variable not leaked outside function"
fi

echo "-----------------------------------"

# ------------------------------------------------
# 4️⃣ Same variable name: Global vs Local
# ------------------------------------------------
STATUS="STOPPED"

update_status() {
  local STATUS="RUNNING"
  echo "🔄 Status inside function: $STATUS"
}

echo "Before function: $STATUS"
update_status
echo "After function:  $STATUS (unchanged ✅)"

echo "-----------------------------------"

# ------------------------------------------------
# 5️⃣ Local variables with arguments
# ------------------------------------------------
add() {
  local a=$1
  local b=$2
  local result=$((a + b))
  echo "➕ Result: $result"
}

add 5 7

echo "-----------------------------------"

# ------------------------------------------------
# 6️⃣ Nested functions & scope behavior
# ------------------------------------------------
outer() {
  local msg="Hello from outer"

  inner() {
    echo "📣 Inner can access outer local: $msg"
  }

  inner
}

outer

echo "-----------------------------------"

# ------------------------------------------------
# 7️⃣ Subshell vs function scope
# ------------------------------------------------
VALUE="original"

(
  VALUE="changed in subshell"
  echo "🔀 Inside subshell: $VALUE"
)

echo "🔒 Outside subshell: $VALUE"

echo "-----------------------------------"

# ------------------------------------------------
# 8️⃣ Best practice example (Prod style)
# ------------------------------------------------
deploy() {
  local env=${1:-dev}
  local version=${2:-latest}

  echo "🚀 Deploying $version to $env"
}

deploy prod v1.4.0
deploy

echo "-----------------------------------"
echo "✅ Scope demo completed successfully"