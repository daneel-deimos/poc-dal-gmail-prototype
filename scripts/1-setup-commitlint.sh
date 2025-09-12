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

# 3. Set up husky
echo "🐺 Setting up husky..."
npm pkg set scripts.prepare="husky"

# 4. Create commit-msg hook
echo "🔗 Creating commit-msg hook..."
echo 'npx --no -- commitlint --edit "$1"' > .husky/commit-msg

# 5. Run husky install to apply changes
npx husky

echo "✅ Setup complete! Commits will now be linted to enforce conventional commit messages."
