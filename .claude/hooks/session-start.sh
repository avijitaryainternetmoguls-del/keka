#!/bin/bash
set -euo pipefail

# Only run in Claude Code on the web (remote) environments.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install Node dependencies. `npm install` is used (rather than `npm ci`) so the
# installed state is cached and re-runs stay fast and idempotent.
npm install

echo "Dependencies installed. Type-check with: npx tsc --noEmit"
