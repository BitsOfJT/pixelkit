#!/usr/bin/env bash
# install-skills.sh — copy pixelkit's agent skills and OpenCode command wrappers
# into the user-level discovery folders (~/.agents/skills and
# ~/.config/opencode/command) and optionally into a project's .agents/skills.
#
# Usage:
#   ./scripts/install-skills.sh              # user-level only
#   ./scripts/install-skills.sh <project>    # user-level + <project>/.agents/skills
#
# Re-run after editing anything under skills/ or commands/.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS=(new-game build-playbook art-pipeline ship-check)

install_skills_into() {
  local dest="$1"
  mkdir -p "$dest"
  for s in "${SKILLS[@]}"; do
    rm -rf "$dest/$s"
    cp -R "$KIT_DIR/skills/$s" "$dest/$s"
    echo "installed $dest/$s"
  done
}

install_skills_into "$HOME/.agents/skills"

# OpenCode slash commands (/new-game, /build-playbook, /art-pipeline, /ship-check)
CMD_DEST="$HOME/.config/opencode/command"
mkdir -p "$CMD_DEST"
for c in "${SKILLS[@]}"; do
  cp "$KIT_DIR/commands/$c.md" "$CMD_DEST/$c.md"
  echo "installed $CMD_DEST/$c.md"
done

if [ "${1:-}" != "" ]; then
  install_skills_into "$1/.agents/skills"
fi
