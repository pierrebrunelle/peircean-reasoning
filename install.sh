#!/usr/bin/env bash
set -euo pipefail

# Peircean-Schön Reasoning Framework — Installer
# Usage:
#   Interactive:  ./install.sh
#   Direct:       ./install.sh --platform cursor-rule --target ./my-project
#   Curl:         curl -fsSL https://raw.githubusercontent.com/pierrebrunelle/peircean-reasoning/main/install.sh | bash

REPO_URL="https://raw.githubusercontent.com/pierrebrunelle/peircean-reasoning/main"

platform_src() {
  case "$1" in
    cursor-rule)    echo "platforms/cursor-rule/peircean-reasoning.mdc" ;;
    cursor-skill)   echo "platforms/cursor-skill/SKILL.md" ;;
    claude-code)    echo "platforms/claude-code/CLAUDE.md" ;;
    github-copilot) echo "platforms/github-copilot/copilot-instructions.md" ;;
    windsurf)       echo "platforms/windsurf/.windsurfrules" ;;
    cline)          echo "platforms/cline/.clinerules" ;;
    agents-md)      echo "platforms/agents-md/AGENTS.md" ;;
    *) return 1 ;;
  esac
}

platform_dest() {
  case "$1" in
    cursor-rule)    echo ".cursor/rules/peircean-reasoning.mdc" ;;
    cursor-skill)   echo ".cursor/skills/peircean-reasoning/SKILL.md" ;;
    claude-code)    echo "CLAUDE.md" ;;
    github-copilot) echo ".github/copilot-instructions.md" ;;
    windsurf)       echo ".windsurfrules" ;;
    cline)          echo ".clinerules" ;;
    agents-md)      echo "AGENTS.md" ;;
    *) return 1 ;;
  esac
}

platform_label() {
  case "$1" in
    cursor-rule)    echo "Cursor (always-on rule)" ;;
    cursor-skill)   echo "Cursor (agent skill)" ;;
    claude-code)    echo "Claude Code (CLAUDE.md)" ;;
    github-copilot) echo "GitHub Copilot" ;;
    windsurf)       echo "Windsurf" ;;
    cline)          echo "Cline" ;;
    agents-md)      echo "AGENTS.md (multi-agent convention)" ;;
    *) return 1 ;;
  esac
}

PLATFORMS="cursor-rule cursor-skill claude-code github-copilot windsurf cline agents-md"

TARGET_DIR=""
PLATFORM=""

usage() {
  cat <<EOF
Peircean-Schön Reasoning Framework Installer

Usage:
  ./install.sh                                    Interactive mode
  ./install.sh --platform <name> [--target <dir>] Direct mode

Platforms: $PLATFORMS

Options:
  --platform  Platform to install for (required in direct mode)
  --target    Target project directory (defaults to current directory)
  --help      Show this help message
EOF
  exit 0
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --platform) PLATFORM="$2"; shift 2 ;;
    --target)   TARGET_DIR="$2"; shift 2 ;;
    --help)     usage ;;
    *)          echo "Unknown option: $1"; usage ;;
  esac
done

TARGET_DIR="${TARGET_DIR:-.}"

fetch_file() {
  local src="$1"
  local dest="$2"
  local dest_dir
  dest_dir="$(dirname "$dest")"
  mkdir -p "$dest_dir"

  local script_dir
  script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

  if [[ -f "$script_dir/$src" ]]; then
    cp "$script_dir/$src" "$dest"
  else
    curl -fsSL "$REPO_URL/$src" -o "$dest"
  fi
}

install_platform() {
  local p="$1"
  local src dest
  src="$(platform_src "$p")"
  dest="$TARGET_DIR/$(platform_dest "$p")"

  if [[ -f "$dest" ]]; then
    echo ""
    echo "  File already exists: $dest"
    read -rp "  Overwrite? [y/N] " answer
    if [[ ! "$answer" =~ ^[Yy] ]]; then
      echo "  Skipped."
      return
    fi
  fi

  fetch_file "$src" "$dest"
  echo "  Installed: $dest"
}

if [[ -n "$PLATFORM" ]]; then
  if ! platform_src "$PLATFORM" > /dev/null 2>&1; then
    echo "Unknown platform: $PLATFORM"
    echo "Available: $PLATFORMS"
    exit 1
  fi
  install_platform "$PLATFORM"
  exit 0
fi

echo ""
echo "Peircean-Schön Reasoning Framework"
echo "==================================="
echo ""
echo "Select a platform to install:"
echo ""

i=1
for p in $PLATFORMS; do
  echo "  $i) $(platform_label "$p")"
  i=$((i + 1))
done

count=$((i - 1))
echo ""
read -rp "Choice [1-$count]: " choice

if [[ -z "$choice" ]] || ! [[ "$choice" =~ ^[0-9]+$ ]] || (( choice < 1 || choice > count )); then
  echo "Invalid choice."
  exit 1
fi

i=1
selected=""
for p in $PLATFORMS; do
  if [[ $i -eq $choice ]]; then
    selected="$p"
    break
  fi
  i=$((i + 1))
done

echo ""
echo "Installing for: $(platform_label "$selected")"

install_platform "$selected"

echo ""
echo "Done. See FRAMEWORK.md for the full reference:"
echo "  https://github.com/pierrebrunelle/peircean-reasoning/blob/main/FRAMEWORK.md"
echo ""
