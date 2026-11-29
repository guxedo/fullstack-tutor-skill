#!/usr/bin/env bash
# Installer for the tutor-fullstack-react-node skill (Agent Skills / SKILL.md format).
# Works on Linux and macOS. For Windows, use install.ps1.
set -euo pipefail

SKILL_NAME="tutor-fullstack-react-node"
REPO_URL="${TUTOR_REPO_URL:-https://github.com/guxedo/fullstack-tutor-skill}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
SRC="$SCRIPT_DIR/skills/$SKILL_NAME"

ALL_AGENTS="claude-code codex cursor gemini-cli antigravity devin windsurf copilot"

usage() {
  cat <<EOF
Usage: ./install.sh [options]

Installs the "$SKILL_NAME" skill into the skill folders of your coding agents.

Options:
  -a, --agent LIST     Comma-separated agents, or "all". Default: the agents detected on this machine.
                       Available: ${ALL_AGENTS// /, }
  -p, --project DIR    Install into a project's folders (DIR/.claude/skills, DIR/.agents/skills, ...)
                       instead of your user (global) folders.
  -l, --link           Symlink instead of copying, so a "git pull" updates every agent.
  -z, --zip            Build dist/$SKILL_NAME.zip to upload to Claude Desktop / claude.ai.
  -u, --uninstall      Remove the skill from the selected agents.
      --list           Show agents, target folders and whether they were detected.
  -h, --help           Show this help.

Examples:
  ./install.sh                         # detected agents, global install
  ./install.sh -a claude-code,codex -l # two agents, symlinked
  ./install.sh -a all -p ~/code/jobtrail
  ./install.sh -z                      # zip for Claude Desktop
EOF
}

# Global folder per agent (user scope).
global_dir() {
  case "$1" in
    claude-code) echo "$HOME/.claude/skills" ;;
    codex)       echo "$HOME/.agents/skills" ;;          # also read by Cursor and Devin
    cursor)      echo "$HOME/.cursor/skills" ;;
    gemini-cli)  echo "$HOME/.gemini/skills" ;;
    antigravity) echo "$HOME/.gemini/config/skills" ;;
    devin)       echo "${XDG_CONFIG_HOME:-$HOME/.config}/devin/skills" ;;  # Devin CLI + Devin Local (Desktop)
    windsurf)    echo "$HOME/.codeium/windsurf/skills" ;; # Windsurf / legacy Devin Desktop (Cascade)
    copilot)     echo "$HOME/.copilot/skills" ;;
    *) return 1 ;;
  esac
}

# Project folder per agent (workspace scope).
project_dir() {
  local p="$2"
  case "$1" in
    claude-code) echo "$p/.claude/skills" ;;
    codex|antigravity) echo "$p/.agents/skills" ;;
    cursor)      echo "$p/.cursor/skills" ;;
    gemini-cli)  echo "$p/.gemini/skills" ;;
    devin)       echo "$p/.devin/skills" ;;
    windsurf)    echo "$p/.windsurf/skills" ;;
    copilot)     echo "$p/.github/skills" ;;
    *) return 1 ;;
  esac
}

# An agent counts as detected when its config folder exists.
detected() {
  case "$1" in
    claude-code) [ -d "$HOME/.claude" ] ;;
    codex)       [ -d "$HOME/.codex" ] ;;
    cursor)      [ -d "$HOME/.cursor" ] ;;
    gemini-cli)  [ -d "$HOME/.gemini" ] && command -v gemini >/dev/null 2>&1 ;;
    antigravity) [ -d "$HOME/.gemini/antigravity" ] || [ -d "$HOME/.gemini/config" ] ;;
    devin)       [ -d "${XDG_CONFIG_HOME:-$HOME/.config}/devin" ] || command -v devin >/dev/null 2>&1 ;;
    windsurf)    [ -d "$HOME/.codeium/windsurf" ] ;;
    copilot)     [ -d "$HOME/.copilot" ] ;;
    *) return 1 ;;
  esac
}

AGENTS=""; PROJECT=""; LINK=0; ZIP=0; UNINSTALL=0; LIST=0
while [ $# -gt 0 ]; do
  case "$1" in
    -a|--agent) AGENTS="${2:-}"; shift 2 ;;
    -p|--project) PROJECT="${2:-}"; shift 2 ;;
    -l|--link) LINK=1; shift ;;
    -z|--zip) ZIP=1; shift ;;
    -u|--uninstall) UNINSTALL=1; shift ;;
    --list) LIST=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

# When run through "curl | bash", there is no local copy: clone the repo first.
if [ ! -f "$SRC/SKILL.md" ]; then
  command -v git >/dev/null 2>&1 || { echo "git is required." >&2; exit 1; }
  TMP="$(mktemp -d)"
  echo "Downloading $REPO_URL ..."
  git clone --depth 1 -q "$REPO_URL" "$TMP/repo"
  SCRIPT_DIR="$TMP/repo"; SRC="$SCRIPT_DIR/skills/$SKILL_NAME"
  if [ "$LINK" = 1 ]; then echo "Note: --link needs a permanent clone; copying instead."; LINK=0; fi
fi

if [ "$LIST" = 1 ]; then
  printf "%-12s %-9s %s\n" AGENT DETECTED "GLOBAL FOLDER"
  for a in $ALL_AGENTS; do
    if detected "$a"; then d=yes; else d=no; fi
    printf "%-12s %-9s %s\n" "$a" "$d" "$(global_dir "$a")"
  done
  exit 0
fi

if [ "$ZIP" = 1 ]; then
  command -v zip >/dev/null 2>&1 || { echo "zip is required (sudo apt install zip)." >&2; exit 1; }
  mkdir -p "$SCRIPT_DIR/dist"
  OUT="$SCRIPT_DIR/dist/$SKILL_NAME.zip"
  rm -f "$OUT"
  (cd "$SCRIPT_DIR/skills" && zip -qr "$OUT" "$SKILL_NAME")
  echo "Created $OUT"
  echo "Upload it in Claude Desktop or claude.ai: Customize > Skills > Upload skill (needs 'Code execution and file creation' enabled)."
  [ -z "$AGENTS" ] && exit 0
fi

# Resolve the agent list.
if [ -z "$AGENTS" ]; then
  for a in $ALL_AGENTS; do detected "$a" && AGENTS="$AGENTS $a"; done
  AGENTS="${AGENTS# }"
  if [ -z "$AGENTS" ]; then
    echo "No agents detected. Use --agent (for example: --agent claude-code,codex) or --agent all." >&2
    exit 1
  fi
  echo "Detected agents: $AGENTS"
elif [ "$AGENTS" = "all" ]; then
  AGENTS="$ALL_AGENTS"
else
  AGENTS="${AGENTS//,/ }"
fi

DONE_DIRS=" "
for a in $AGENTS; do
  if [ -n "$PROJECT" ]; then dir="$(project_dir "$a" "$PROJECT")" || { echo "Unknown agent: $a" >&2; exit 1; }
  else dir="$(global_dir "$a")" || { echo "Unknown agent: $a" >&2; exit 1; }; fi
  target="$dir/$SKILL_NAME"
  case "$DONE_DIRS" in *" $dir "*) echo "  $a: shares $dir (already done)"; continue ;; esac
  DONE_DIRS="$DONE_DIRS$dir "
  if [ "$UNINSTALL" = 1 ]; then
    if [ -e "$target" ] || [ -L "$target" ]; then rm -rf "$target"; echo "  $a: removed $target"; else echo "  $a: not installed"; fi
    continue
  fi
  mkdir -p "$dir"
  rm -rf "$target"
  if [ "$LINK" = 1 ]; then ln -s "$SRC" "$target"; mode="linked"; else cp -R "$SRC" "$target"; mode="copied"; fi
  echo "  $a: $mode to $target"
done

[ "$UNINSTALL" = 1 ] || echo "Done. Restart your agents so they pick up the skill, then ask for the \"$SKILL_NAME\" skill (or type /$SKILL_NAME where slash commands are supported)."
