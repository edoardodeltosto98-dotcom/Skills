#!/usr/bin/env bash
# Installa tutte le skill e le integrazioni elencate in README.md.
# Uso: bash install.sh   (da eseguire nella cartella di lavoro desiderata)
set -euo pipefail

npx -y skills@latest add emilkowalski/skills -y
npx -y skills add pbakaus/impeccable -y
npx -y skills add https://github.com/Leonxlnx/taste-skill --skill "design-taste-frontend" -y
npx -y ctx7@latest setup --claude --mcp --oauth --yes
