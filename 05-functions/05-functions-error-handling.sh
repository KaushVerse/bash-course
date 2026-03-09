#!/usr/bin/env bash
# ------------------------------------------------
# File: 05-functions-error-handling.sh
# Topic: Bash Functions - Error Handling
# ------------------------------------------------

set -euo pipefail

echo "⚠️ Bash Error Handling Demo"
echo "-----------------------------------"

# ------------------------------------------------
# 1️⃣ Basic error handler
# ------------------------------------------------
error_exit() {
  echo "❌ ERROR: $1"
  exit 1
}

check_file() {
  local file=$1

  if [ ! -f "$file" ]; then
    error_exit "File '$file' not found"
  fi

  echo "✅ File exists: $file"
}

check_file "test.txt" || true

echo "-----------------------------------"

# ------------------------------------------------
# 2️⃣ Trap for unexpected errors
# ------------------------------------------------
handle_error() {
  echo "🚨 Script failed at line $1"
}

trap 'handle_error $LINENO' ERR

fail_demo() {
  echo "Running risky command..."
  ls nonexistent_file
}

fail_demo || true

echo "-----------------------------------"

# ------------------------------------------------
# 3️⃣ Cleanup using trap
# ------------------------------------------------
cleanup() {
  echo "🧹 Cleaning temporary files..."
  rm -f /tmp/demo_file
}

trap cleanup EXIT

create_temp() {
  echo "Creating temp file..."
  touch /tmp/demo_file
}

create_temp

echo "-----------------------------------"

# ------------------------------------------------
# 4️⃣ Retry logic (very common in DevOps)
# ------------------------------------------------
retry() {
  local attempts=$1
  shift

  local count=0

  until "$@"; do
    exit_code=$?
    count=$((count + 1))

    if [ $count -lt $attempts ]; then
      echo "🔁 Retry $count/$attempts..."
      sleep 2
    else
      echo "❌ Command failed after $attempts attempts"
      return $exit_code
    fi
  done
}

unstable_command() {
  return $((RANDOM % 2))
}

retry 5 unstable_command

echo "-----------------------------------"

# ------------------------------------------------
# 5️⃣ Logging helpers (real scripts)
# ------------------------------------------------
log_info() {
  echo "ℹ️ [INFO] $1"
}

log_warn() {
  echo "⚠️ [WARN] $1"
}

log_error() {
  echo "❌ [ERROR] $1"
}

log_info "Server starting"
log_warn "Disk usage high"
log_error "Connection timeout"

echo "-----------------------------------"

# ------------------------------------------------
# 6️⃣ Validate input arguments
# ------------------------------------------------
validate_port() {
  local port=$1

  if ! [[ "$port" =~ ^[0-9]+$ ]]; then
    log_error "Port must be a number"
    return 1
  fi

  if [ "$port" -lt 1 ] || [ "$port" -gt 65535 ]; then
    log_error "Port out of valid range"
    return 1
  fi

  log_info "Port valid: $port"
}

validate_port 8080
validate_port abc || true

echo "-----------------------------------"
echo "✅ Error handling demo completed"