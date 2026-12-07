# taste

Personal, portable `TASTE.md` repository encoding concrete UI, UX, motion, visual craft, and interaction preferences across **every AI coding agent** (Antigravity, Claude Code, OpenAI Codex, Gemini CLI, Cursor, Windsurf, and GitHub Copilot), complete with a self-evolving **Taste Update Proposal** workflow.

## Repository Structure

```text
taste/
├── TASTE.md                          # Canonical source of truth (micro-rules + update protocol)
├── AGENTS.md                         # Universal entry point (Codex, Antigravity, OpenCode, Cursor)
├── CLAUDE.md                         # Claude Code entry point (@TASTE.md)
├── GEMINI.md                         # Gemini CLI / Antigravity entry point
├── skills/taste/SKILL.md             # Cross-agent Agent Skill definition
├── adapters/
│   ├── antigravity-rule.md           # For .agents/rules/taste.md (trigger: always_on)
│   ├── cursor-taste.mdc              # For .cursor/rules/taste.mdc (alwaysApply: true)
│   ├── windsurf-taste.md             # For .windsurf/rules/taste.md (trigger: always_on)
│   └── copilot-instructions.md       # For .github/copilot-instructions.md
└── scripts/
    └── install.sh                    # Safe idempotent global or per-project installer
```

## How Cross-Agent Enforcement Works

AI coding agents auto-load different entry files (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, `.cursor/rules/*.mdc`, etc.), not arbitrary custom filenames. To guarantee every agent actually reads and obeys `TASTE.md`:

| Agent | Discovery Mechanism | Wired Target |
| :--- | :--- | :--- |
| **Antigravity / Gemini CLI** | Workspace `GEMINI.md`, `AGENTS.md`, `.agents/rules/*.md`, global `~/.gemini/config/skills/` | `GEMINI.md`, `.agents/rules/taste.md`, `skills/taste` |
| **Claude Code** | Global `~/.claude/CLAUDE.md` (`@` import) and project `CLAUDE.md` | `CLAUDE.md` (`@TASTE.md`), `~/.claude/skills/taste` |
| **OpenAI Codex CLI** | Global `~/.codex/AGENTS.md` and project `AGENTS.md` | `AGENTS.md`, `~/.agents/skills/taste` |
| **Cursor** | Project `.cursor/rules/*.mdc` (`alwaysApply: true`) & `AGENTS.md` | `adapters/cursor-taste.mdc` |
| **Windsurf** | Project `.windsurf/rules/taste.md` (`trigger: always_on`) | `adapters/windsurf-taste.md` |
| **GitHub Copilot** | Project `.github/copilot-instructions.md` | `adapters/copilot-instructions.md` |

Every adapter strictly commands the agent to **read `TASTE.md` in full** before making frontend/design/mockup decisions.

## Self-Evolving Loop (`Taste Update Proposal`)

`TASTE.md` grows with you without letting agents rewrite your rules silently:

1. During normal coding/design work, you give a new critique or preference (e.g., *"no kotak on table buttons"* or *"tab indicator glides smoothly, panel content swaps at 0ms"*).
2. The agent finishes your immediate request first.
3. If the instruction is missing from `TASTE.md` and represents a reusable cross-project taste rule, the agent appends a **`Taste Update Proposal`** at the end of its reply with:
   - Exact 1-2 line **Proposed Rule** and target section,
   - One-sentence **Why**,
   - Explicit yes/no confirmation ask.
4. Only after you approve (`yes` / `gas update`), the agent edits `TASTE.md` (and you commit/push to GitHub).

## Quick Setup

### 1. Clone anywhere (e.g. `~/project/taste`)

```bash
git clone https://github.com/ryandaaa/taste.git ~/project/taste
cd ~/project/taste
```

### 2. Global machine setup (recommended for personal machine)

Installs `~/.taste/TASTE.md`, registers `skills/taste` across Antigravity/Claude/Codex, and injects non-destructive fenced pointers (`<!-- ryandaaa/taste:start --> ... <!-- ryandaaa/taste:end -->`) into your global agent instruction files without overwriting existing personal notes:

```bash
./scripts/install.sh --global
```

Pass `--copy` if you prefer standalone file copies over symlinks (`./scripts/install.sh --global --copy`).

### 3. Per-project setup (share inside team or standalone repos)

Wires `TASTE.md` and all agent adapters directly into another repository:

```bash
./scripts/install.sh --project /path/to/your-project
```

Use `--copy` (`./scripts/install.sh --project /path/to/your-project --copy`) if you want committed standalone files inside that repo rather than symlinks pointing back to `~/project/taste`.

## Keeping `TASTE.md` Synced

If installed with symlinks (`--global` or `--project`), approving a `Taste Update Proposal` in any project updates `~/project/taste/TASTE.md` immediately:

```bash
cd ~/project/taste
git diff TASTE.md
git add TASTE.md && git commit -m "Update TASTE.md" && git push
```
