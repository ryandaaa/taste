#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE=""
TARGET_DIR=""
USE_COPY=0

usage() {
  cat <<'EOF'
Usage:
  ./scripts/install.sh --global [--copy]
  ./scripts/install.sh --project <target-repo-path> [--copy]

Modes:
  --global            Install ~/.taste/TASTE.md, global agent skills, and fenced global pointers.
  --project <path>    Install TASTE.md and agent adapters into an existing project repository.
  --copy              Copy files instead of creating symlinks (useful when target cannot follow links).
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global)
      MODE="global"
      shift
      ;;
    --project)
      MODE="project"
      TARGET_DIR="${2:-}"
      if [[ -z "$TARGET_DIR" ]]; then
        echo "Error: --project requires a target directory path." >&2
        exit 1
      fi
      shift 2
      ;;
    --copy)
      USE_COPY=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ -z "$MODE" ]]; then
  usage
  exit 1
fi

link_or_copy_file() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  rm -rf "$dst"
  if [[ "$USE_COPY" -eq 1 ]]; then
    cp "$src" "$dst"
  else
    ln -s "$src" "$dst"
  fi
}

link_or_copy_dir() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  rm -rf "$dst"
  if [[ "$USE_COPY" -eq 1 ]]; then
    cp -R "$src" "$dst"
  else
    ln -s "$src" "$dst"
  fi
}

upsert_fenced_block() {
  local file="$1"
  local block_text="$2"
  mkdir -p "$(dirname "$file")"
  python3 - "$file" "$block_text" <<'PY'
import pathlib, re, sys

path = pathlib.Path(sys.argv[1])
block = sys.argv[2].strip("\n")
start_tag = "<!-- ryandaaa/taste:start -->"
end_tag = "<!-- ryandaaa/taste:end -->"
full_block = f"{start_tag}\n{block}\n{end_tag}\n"

if path.exists():
    content = path.read_text(encoding="utf-8")
    pattern = re.compile(re.escape(start_tag) + r".*?" + re.escape(end_tag) + r"\n?", re.DOTALL)
    if pattern.search(content):
        new_content = pattern.sub(full_block, content, count=1)
    else:
        sep = "\n\n" if content.strip() else ""
        new_content = content.rstrip() + sep + full_block
else:
    new_content = full_block

path.write_text(new_content, encoding="utf-8")
PY
}

if [[ "$MODE" == "global" ]]; then
  link_or_copy_file "$REPO_ROOT/TASTE.md" "$HOME/.taste/TASTE.md"
  link_or_copy_dir "$REPO_ROOT/skills/taste" "$HOME/.agents/skills/taste"
  link_or_copy_dir "$REPO_ROOT/skills/taste" "$HOME/.gemini/config/skills/taste"
  link_or_copy_dir "$REPO_ROOT/skills/taste" "$HOME/.claude/skills/taste"

  CLAUDE_BLOCK='@~/.taste/TASTE.md

## Mandatory Owner Taste Enforcement
Before any UI, UX, CSS, layout, motion, copy, or visual mockup task, read `~/.taste/TASTE.md` in full (or `./TASTE.md` if present in the repo) and apply Sections 0 to 5 across all routes and themes. Whenever the user states a durable new design/UX rule missing from `TASTE.md`, append a `Taste Update Proposal` at the end of your reply and wait for explicit approval before editing.'

  GENERIC_BLOCK='## Mandatory Owner Taste Enforcement (`TASTE.md`)
Before planning, writing, or modifying any UI, UX, CSS, layout, motion, copy, or visual mockup, you MUST read `~/.taste/TASTE.md` (or `./TASTE.md` when present in the project) in full and apply Sections 0 to 5 across every route, drawer, modal, and theme. Whenever the user introduces a durable new UI/UX preference missing from `TASTE.md`, finish the task cleanly first, then append a `Taste Update Proposal` asking confirmation before editing `TASTE.md`.'

  upsert_fenced_block "$HOME/.claude/CLAUDE.md" "$CLAUDE_BLOCK"
  upsert_fenced_block "$HOME/.codex/AGENTS.md" "$GENERIC_BLOCK"
  upsert_fenced_block "$HOME/.gemini/GEMINI.md" "$GENERIC_BLOCK"
  upsert_fenced_block "$HOME/.gemini/config/rules/taste.md" "$GENERIC_BLOCK"

  echo "Installed global taste pointers and skill:"
  echo "  - $HOME/.taste/TASTE.md"
  echo "  - $HOME/.agents/skills/taste"
  echo "  - $HOME/.gemini/config/skills/taste"
  echo "  - $HOME/.claude/skills/taste"
  echo "  - Fenced rules in ~/.claude/CLAUDE.md, ~/.codex/AGENTS.md, ~/.gemini/GEMINI.md, ~/.gemini/config/rules/taste.md"
  exit 0
fi

TARGET_ABS="$(cd "$TARGET_DIR" && pwd)"

link_or_copy_file "$REPO_ROOT/TASTE.md" "$TARGET_ABS/TASTE.md"
link_or_copy_dir "$REPO_ROOT/skills/taste" "$TARGET_ABS/.agents/skills/taste"
link_or_copy_file "$REPO_ROOT/adapters/antigravity-rule.md" "$TARGET_ABS/.agents/rules/taste.md"
link_or_copy_file "$REPO_ROOT/adapters/cursor-taste.mdc" "$TARGET_ABS/.cursor/rules/taste.mdc"
link_or_copy_file "$REPO_ROOT/adapters/windsurf-taste.md" "$TARGET_ABS/.windsurf/rules/taste.md"

PROJECT_CLAUDE='@TASTE.md

## Mandatory Owner Taste Enforcement
Before any UI, UX, CSS, layout, motion, copy, or visual mockup task, read `./TASTE.md` in full and follow Sections 0 to 5. Append a `Taste Update Proposal` at the end of your reply when the owner introduces a durable new preference missing from `TASTE.md`.'

PROJECT_GENERIC='## Mandatory Owner Taste Enforcement (`TASTE.md`)
Before planning, writing, or modifying any UI, UX, CSS, layout, motion, copy, or visual mockup, you MUST read `./TASTE.md` in full and apply Sections 0 to 5 across all routes, drawers, modals, and themes. Append a `Taste Update Proposal` asking confirmation before editing `TASTE.md` whenever a durable new preference emerges.'

upsert_fenced_block "$TARGET_ABS/AGENTS.md" "$PROJECT_GENERIC"
upsert_fenced_block "$TARGET_ABS/GEMINI.md" "$PROJECT_GENERIC"
upsert_fenced_block "$TARGET_ABS/CLAUDE.md" "$PROJECT_CLAUDE"
upsert_fenced_block "$TARGET_ABS/.github/copilot-instructions.md" "$PROJECT_GENERIC"

echo "Installed taste setup into project: $TARGET_ABS"
echo "  - $TARGET_ABS/TASTE.md"
echo "  - $TARGET_ABS/AGENTS.md, CLAUDE.md, GEMINI.md"
echo "  - $TARGET_ABS/.agents/{rules/taste.md,skills/taste}"
echo "  - $TARGET_ABS/.cursor/rules/taste.mdc"
echo "  - $TARGET_ABS/.windsurf/rules/taste.md"
echo "  - $TARGET_ABS/.github/copilot-instructions.md"
