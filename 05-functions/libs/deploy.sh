#!/usr/bin/env bash

deploy_app() {

  local env=$1
  local version=$2

  echo "🚀 Deploying version $version to $env"

  sleep 2

  echo "📦 Building containers"
  sleep 1

  echo "🌐 Starting services"
  sleep 1

  echo "✅ Deployment successful"
}