#!/bin/bash

# This script sets up a new or existing Google Cloud Project for the Gmail Add-on.

# --- Check for gcloud ---
if ! command -v gcloud &> /dev/null
then
    echo "gcloud could not be found. Please install the Google Cloud SDK."
    echo "https://cloud.google.com/sdk/docs/install"
    exit 1
fi

# --- Project Selection ---
read -p "Do you want to create a new GCP project? (y/n) " CREATE_NEW_PROJECT
if [[ "$CREATE_NEW_PROJECT" == "y" || "$CREATE_NEW_PROJECT" == "Y" ]]; then
    read -p "Enter a unique Project ID for the new project: " PROJECT_ID
    echo "Creating new project '$PROJECT_ID'..."
    gcloud projects create "$PROJECT_ID"
    if [ $? -ne 0 ]; then
        echo "Failed to create project. Please check the Project ID and your permissions."
        exit 1
    fi
else
    read -p "Enter the existing Project ID: " PROJECT_ID
fi

echo "Setting active project to '$PROJECT_ID'..."
gcloud config set project "$PROJECT_ID"

# --- Billing ---
echo "You need to link a billing account to enable APIs."
echo "Listing your available billing accounts..."
gcloud beta billing accounts list

read -p "Enter your Billing Account ID from the list above: " BILLING_ACCOUNT_ID
echo "Linking project '$PROJECT_ID' to billing account '$BILLING_ACCOUNT_ID'..."
gcloud beta billing projects link "$PROJECT_ID" --billing-account="$BILLING_ACCOUNT_ID"
if [ $? -ne 0 ]; then
    echo "Failed to link billing account. Please check the Billing Account ID and your permissions."
    exit 1
fi

# --- Enable APIs ---
echo "Enabling required APIs..."

echo "Enabling Google Workspace API (gsuiteaddons.googleapis.com)..."
gcloud services enable gsuiteaddons.googleapis.com

echo "Enabling Gmail API (gmail.googleapis.com)..."
gcloud services enable gmail.googleapis.com

# The Gemini API is part of the Vertex AI platform.
echo "Enabling Vertex AI API for Gemini (aiplatform.googleapis.com)..."
gcloud services enable aiplatform.googleapis.com

echo "Project setup complete. '$PROJECT_ID' is ready."
