#!/usr/bin/env bash
# ------------------------------------------------
# File: 06-functions-real-devops.sh
# Topic: Real DevOps Style Bash Functions
# ------------------------------------------------

set -euo pipefail

APP_NAME="my-app"
VERSION="1.0.0"
DEPLOY_ENV=${1:-dev}

# ------------------------------------------------
# 📜 Logging Functions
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

# ------------------------------------------------
# ⚙️ Load Configuration
# ------------------------------------------------

load_config() {
  log_info "Loading configuration..."

  CONFIG_FILE="./config.env"

  if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
    log_info "Config loaded"
  else
    log_warn "Config file not found, using defaults"
  fi
}

# ------------------------------------------------
# 🌐 Health Check
# ------------------------------------------------

check_server_health() {

  local url=$1

  log_info "Checking server health: $url"

  if curl -fs "$url" >/dev/null 2>&1; then
    log_info "Server healthy"
    return 0
  else
    log_error "Server unhealthy"
    return 1
  fi
}

# ------------------------------------------------
# 🔁 Retry Mechanism
# ------------------------------------------------

retry() {

  local attempts=$1
  shift

  local count=0

  until "$@"; do
    count=$((count + 1))

    if [ $count -lt $attempts ]; then
      log_warn "Retry $count/$attempts..."
      sleep 2
    else
      log_error "Command failed after retries"
      return 1
    fi
  done
}

# ------------------------------------------------
# 🚀 Deploy Application
# ------------------------------------------------

deploy() {

  log_info "Starting deployment"

  log_info "App: $APP_NAME"
  log_info "Version: $VERSION"
  log_info "Environment: $DEPLOY_ENV"

  sleep 2

  log_info "Building application..."
  sleep 1

  log_info "Deploying containers..."
  sleep 1

  log_info "Deployment completed"
}

# ------------------------------------------------
# ↩️ Rollback
# ------------------------------------------------

rollback() {

  log_error "Deployment failed, rolling back..."

  sleep 2

  log_info "Previous version restored"
}

# ------------------------------------------------
# 🧹 Cleanup
# ------------------------------------------------

cleanup() {

  log_info "Cleaning temporary files"
}

trap cleanup EXIT

# ------------------------------------------------
# 🧠 Main Pipeline
# ------------------------------------------------

main() {

  log_info "Pipeline started"

  load_config

  retry 3 check_server_health "https://google.com" || rollback

  deploy

  log_info "Pipeline completed successfully"
}

main