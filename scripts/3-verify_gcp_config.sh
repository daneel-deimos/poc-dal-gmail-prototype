#!/bin/bash

# This script verifies the GCP project configuration.
# It checks the active project, its billing status, and ensures a list of
# required services are enabled.
#
# Usage: ./verify_gcp_config.sh <service1> <service2> ...
# Example: ./verify_gcp_config.sh cloudresourcemanager.googleapis.com serviceusage.googleapis.com

# Exit immediately if a command exits with a non-zero status.
set -e

# --- Helper Functions for Colored Output ---
Color_Off='''\033[0m'''
BGreen='''\033[1;32m'''
BRed='''\033[1;31m'''
BYellow='''\033[1;33m'''

ok() {
  echo -e "${BGreen}OK${Color_Off}"
}

error() {
  echo -e "${BRed}ERROR${Color_Off}"
}

# --- Verification Steps ---

echo "--- Verifying GCP Configuration ---"

# 1. Check for active project
echo -n "Checking for active project... "
PROJECT_ID=$(gcloud config get-value project 2>/dev/null)
if [ -z "$PROJECT_ID" ]; then
  error
  echo "No active GCP project is set."
  echo "Please run 'gcloud config set project YOUR_PROJECT_ID'"
  exit 1
fi
ok
echo -e "Active project is: ${BYellow}$PROJECT_ID${Color_Off}"

# 2. Check if billing is enabled
echo -n "Checking billing status for project '$PROJECT_ID'... "
if ! gcloud beta billing projects describe "$PROJECT_ID" --format="value(billingEnabled)" | grep -q "True"; then
  error
  echo "Billing is not enabled for project '$PROJECT_ID'."
  echo "Please link the project to a billing account."
  exit 1
fi
ok

# 3. Check for required services
REQUIRED_SERVICES=(
  "gsuiteaddons.googleapis.com"
  "gmail.googleapis.com"
  "aiplatform.googleapis.com"
)

echo "Checking enabled services for project '$PROJECT_ID'..."
ENABLED_SERVICES=$(gcloud services list --enabled --format="value(config.name)")
ALL_SERVICES_OK=true

for service in "${REQUIRED_SERVICES[@]}"; do
  echo -n "  - Checking for '$service'... "
  if echo "$ENABLED_SERVICES" | grep -q "^$service$"; then
    ok
  else
    error
    ALL_SERVICES_OK=false
  fi
done

echo "-------------------------------------"
if [ "$ALL_SERVICES_OK" = true ]; then
  echo -e "${BGreen}All checks passed successfully!${Color_Off}"
  exit 0
else
  echo -e "${BRed}Some services are not enabled.${Color_Off}"
  echo "Please enable the missing services using 'gcloud services enable <service_name>'"
  exit 1
fi
