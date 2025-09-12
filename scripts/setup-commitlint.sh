#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

# --- Main Script ---

echo "🚀 Starting commitlint and husky setup..."

# 1. Install dev dependencies
echo "📦 Installing dev dependencies (@commitlint/cli, @commitlint/config-conventional, husky)..."
npm install --save-dev @commitlint/cli @commitlint/config-conventional husky

# 2. Create commitlint.config.js
echo "📝 Creating commitlint.config.js..."
cat <<EOF > commitlint.config.js
module.exports = {
  extends: ['@commitlint/config-conventional'],
};
EOF

# 3. Enable husky
echo "🐺 Enabling husky..."
npx husky install

# 4. Add commit-msg hook to husky
echo "🔗 Adding commit-msg hook..."
npx husky add .husky/commit-msg 'npx --no -- commitlint --edit "$1"'

# 5. Add prepare script to package.json
# This uses `npm pkg` which is a clean way to manipulate package.json from the CLI
echo "🔧 Adding 'prepare' script to package.json..."
npm pkg set scripts.prepare="husky install"

echo "✅ Setup complete! Commits will now be linted to enforce conventional commit messages."
