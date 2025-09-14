# Getting Started
Use nvm to manage your node version.
```bash
nvm use
```
This will use the node version specified in the `.nvmrc` file (`v22.19.0`).

# Commitlint
This project uses commitlint to enforce conventional commit messages.

# Deployment

To deploy the add-on, use the following commands:

```bash
npx clasp push
```

This command pushes the local code to the Google Apps Script project.

```bash
npx clasp deploy
```

This command creates a new version of the add-on. 

**Note:** The `appsscript.json` file must include a `urlFetchWhitelist` property that contains the URLs the script is allowed to access. For this project, the following URL must be whitelisted:

```json
"urlFetchWhitelist": [
  "https://generativelanguage.googleapis.com/"
]
```
