#!/usr/bin/env bash
# install-skills.sh — copy pixelkit's agent skills into the user-level skill
# discovery folder (~/.agents/skills) and optionally into a project's
# .agents/skills (Claude Code reads .claude/skills too; copy there if needed).
#
# Usage:
#   ./scripts/install-skills.sh              # user-level only
#   ./scripts/install-skills.sh <project>    # user-level + <project>/.agents/skills
#
# Re-run after editing anything under skills/.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS=(new-game build-playbook art-pipeline ship-check)

install_into() {
  local dest="$1"
  mkdir -p "$dest"
  for s in "${SKILLS[@]}"; do
    rm -rf "$dest/$s"
    cp -R "$KIT_DIR/skills/$s" "$dest/$s"
    echo "installed $dest/$s"
  done
}

install_into "$HOME/.agents/skills"

if [ "${1:-}" != "" ]; then
  install_into "$1/.agents/skills"
fi
