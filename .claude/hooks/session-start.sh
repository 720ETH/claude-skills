#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Node.js dependencies for the Astro docs site
if [ -f "$CLAUDE_PROJECT_DIR/site/package.json" ]; then
  echo "Installing site dependencies..."
  npm install --prefix "$CLAUDE_PROJECT_DIR/site"
fi

# Install PyYAML for skill validation scripts
pip install --quiet pyyaml
