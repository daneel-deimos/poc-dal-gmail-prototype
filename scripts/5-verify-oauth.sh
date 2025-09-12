#!/bin/bash

# Check if the client_secret.json file exists
if [ ! -f "client_secret.json" ]; then
  echo "client_secret.json not found. Please make sure you have downloaded it and placed it in the project root."
  exit 1
fi

# Run the gcloud command to get the token
echo "Attempting to get an OAuth token. A browser window will open for you to authorize the application."
gcloud auth application-default login --client-id-file=client_secret.json --scopes="https://www.googleapis.com/auth/gmail.readonly,https://www.googleapis.com/auth/cloud-platform"

# Check the exit code of the gcloud command
if [ $? -eq 0 ]; then
  echo "OAuth configuration seems to be correct. A token was successfully obtained."
else
  echo "There was an error obtaining the OAuth token. Please check your configuration."
fi
