#!/bin/bash
set -euo pipefail

# Solo nelle sessioni cloud
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo '{"async": true, "asyncTimeout": 300000}'

cd "${CLAUDE_PROJECT_DIR:-.}"

# Reinstalla le skill solo se install.sh è cambiato o le skill mancano
mkdir -p .claude/skills
hashes=.claude/skills/.session-start.sha256
if ! sha256sum --check --status "$hashes" 2>/dev/null; then
  rm -f "$hashes"
  bash install.sh
  sha256sum .claude/hooks/session-start.sh install.sh > "$hashes" || rm -f "$hashes"
fi
