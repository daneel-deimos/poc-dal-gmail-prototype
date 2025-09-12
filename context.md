# Project Context for AI Assistants

This document provides context for AI assistants to understand and effectively contribute to this project.

## 1. Project Overview

This project is a proof-of-concept (POC) for a Gmail Add-on, likely integrating with Google Cloud Platform services. The project is named `poc-dal-gmail-prototype`.

## 2. Key Technologies

- **Languages:** JavaScript, Bash
- **Package Manager:** npm
- **Cloud Provider:** Google Cloud Platform (GCP) via `gcloud` CLI
- **Linting/Hooks:**
    - `husky`: For managing Git hooks.
    - `commitlint`: For enforcing the Conventional Commits specification.

## 3. Project Structure

- `.github/`: Contains GitHub-specific files, such as the `pull_request_template.md`.
- `docs/`: Contains project documentation, like `PROCESS.md`.
- `scripts/`: Contains shell scripts for setting up and verifying the development environment. The scripts are numbered to be run in sequence.
- `node_modules/`: Contains npm dependencies.

## 4. Important Files

- `package.json`: Defines project metadata, dependencies, and npm scripts.
- `commitlint.config.js`: Configures the rules for commit message linting.
- `.husky/`: Contains the Git hook configurations. The `commit-msg` hook is used to trigger `commitlint`.
- `scripts/1-setup-commitlint.sh`: Script to install and configure `husky` and `commitlint`.
- `scripts/2-setup-gcp-project.sh`: Script to set up the associated GCP project, including billing and APIs.
- `scripts/3-verify_gcp_config.sh`: Script to verify that the GCP project is configured correctly.

## 5. Development Workflow

1.  **Setup:** Run the scripts in the `scripts/` directory in their numbered order to set up the development environment.
2.  **Committing:** All commit messages are linted and must adhere to the Conventional Commits standard (e.g., `feat: add new feature`).

## 6. GCP Configuration

- **Project ID:** `poc-dal-prototype`