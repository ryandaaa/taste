---
name: taste
description: Mandatory owner UI/UX/motion/visual taste enforcer and self-updating TASTE.md workflow. Load before ANY frontend, styling, interaction timing, layout, or mockup task, and use to propose durable new TASTE.md rules when discovered.
---

# Personal Taste Enforcer & Evolver

## Pre-Flight Read

Before planning or editing UI, CSS, layout, motion, copy, or mockups:

1. Locate and read `TASTE.md`:
   - Check `./TASTE.md` in the active workspace root first.
   - Fall back to `~/.taste/TASTE.md` if the current project does not ship a local copy.
2. Apply every rule across **Sections 0 to 5** systematically across all routes, drawers, modals, and Light/Dark themes.

## Living Taste Update Proposal Workflow

During any session, evaluate user corrections or new aesthetic directives against the current `TASTE.md`:

- **Qualifies for proposal** when the instruction expresses a repeatable cross-project taste rule (visual restraint, border weight, motion curve/split, scrollbar hygiene, row actions, layout ergonomics, showcase framing) that is missing or under-specified in `TASTE.md`.
- **Does NOT qualify** when it is project-specific business logic, literal domain text, or a temporary one-off override.

When a rule qualifies:

1. Finish the user's immediate request cleanly first.
2. Append **`## Taste Update Proposal`** to your final message with:
   - **Target Section:** exact section in `TASTE.md`
   - **Proposed Addition:** 1-2 crisp lines written in the style of `TASTE.md`
   - **Trigger Reason:** 1 short sentence noting the user feedback that prompted it
   - **Confirmation Ask:** clear yes/no question asking whether to write the update into `TASTE.md`
3. Never edit `TASTE.md` without explicit approval.
4. Once approved, apply cleanly without bloating or duplicating existing rules, and remind or run `git` push if synced with `ryandaaa/taste` when requested.
