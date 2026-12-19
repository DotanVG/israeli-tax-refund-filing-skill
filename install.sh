#!/usr/bin/env bash
# Install the israeli-tax-refund-filing skill for Claude Code (macOS, Linux, Git Bash on Windows).
#
# Usage: ./install.sh [options]
#   --project    install into ./.claude/skills instead of ~/.claude/skills
#
# What it changes on your machine:
#   - copies israeli-tax-refund-filing/ into the skills folder; an existing copy is moved to
#     ~/.claude/skill-backups/ first (outside the skills folder, so it does not load twice).
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/.claude/skills"
for arg in "$@"; do
  case "$arg" in
    --project) dest="$(pwd)/.claude/skills" ;;
    -h|--help) sed -n '2,9p' "$0"; exit 0 ;;
    *) echo "unknown option: $arg (see --help)"; exit 1 ;;
  esac
done

mkdir -p "$dest"
if [ -e "$dest/israeli-tax-refund-filing" ]; then
  backup="$HOME/.claude/skill-backups/israeli-tax-refund-filing-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$(dirname "$backup")"
  mv "$dest/israeli-tax-refund-filing" "$backup"
  echo "existing copy moved to: $backup"
fi
cp -r "$here/israeli-tax-refund-filing" "$dest/israeli-tax-refund-filing"
echo "installed: $dest/israeli-tax-refund-filing"
echo "done. Restart Claude Code so the skill loads."
