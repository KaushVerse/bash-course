#!/usr/bin/env bash
# ------------------------------------------------
# File: 07-functions-libraries.sh
# Topic: Bash Function Libraries
# ------------------------------------------------

set -euo pipefail

# Load libraries
source ./libs/logging.sh
source ./libs/utils.sh
source ./libs/deploy.sh

main() {

  log_info "Starting application pipeline"

  check_dependencies curl git

  load_config

  deploy_app "prod" "1.2.0"

  log_info "Pipeline finished"
}

main