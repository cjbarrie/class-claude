#!/usr/bin/env bash
# install.sh — copies skills/ into .claude/skills/ so Claude Code can find them.
# Run this once after cloning, and again after pulling updates to skills.
#
# Usage: ./install.sh
# Optional: ./install.sh --clean   (removes .claude/skills/ first, then reinstalls)

set -e

SKILLS_SRC="$(cd "$(dirname "$0")/skills" && pwd)"
SKILLS_DST="$(cd "$(dirname "$0")" && pwd)/.claude/skills"

# --clean flag
if [[ "$1" == "--clean" ]]; then
  echo "Removing existing .claude/skills/ ..."
  rm -rf "$SKILLS_DST"
fi

echo "Installing skills from skills/ → .claude/skills/"
echo ""

mkdir -p "$SKILLS_DST"

# Copy each skill directory
for skill_dir in "$SKILLS_SRC"/*/; do
  skill_name="$(basename "$skill_dir")"

  # Skip README and any non-directory
  if [[ "$skill_name" == "README.md" ]]; then
    continue
  fi

  dst="$SKILLS_DST/$skill_name"

  if [[ -d "$dst" ]]; then
    echo "  updating  $skill_name"
  else
    echo "  installing $skill_name"
  fi

  # rsync preserves subdirectories (scripts/, etc.) and only copies changed files
  rsync -a --delete "$skill_dir" "$dst/"
done

echo ""
echo "Done. $(ls "$SKILLS_DST" | wc -l | tr -d ' ') skills installed in .claude/skills/"
echo ""
echo "Launch Claude Code with:  claude"
echo "Type / to see available commands."
