#!/usr/bin/env bash

check_dependencies() {

  for cmd in "$@"; do

    if ! command -v "$cmd" >/dev/null 2>&1; then
      echo "❌ Missing dependency: $cmd"
      exit 1
    fi

    echo "✅ Found dependency: $cmd"

  done
}

load_config() {

  CONFIG_FILE="./config.env"

  if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
    echo "⚙️ Config loaded"
  else
    echo "⚠️ Config file missing"
  fi
}