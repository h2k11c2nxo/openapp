# Codex LT Canonical Source

- Date: 2026-04-22
- Time: 2026-04-22 16:40:48 +0700
- Trigger: user requested that Codex use `.codex-lt` from now on and ignore `.codex`
- Change type: context / workflow / canonical-source
- Files touched:
  - `AGENTS.md`
  - `.codex-lt/context/history/2026-04-22-codex-lt-canonical-source.md`

## Summary
- Updated `AGENTS.md` so Codex now treats `.codex-lt/` as the primary source for agents, skills, commands, workflows, and shared context.
- Added an explicit rule to ignore `.codex/` unless the user asks to use the older source explicitly.
- Repointed all repo-level Codex path references in `AGENTS.md` from `.codex/` to `.codex-lt/`.

## Reason
- The repo now has a dedicated `.codex-lt` tree that the user wants to use as the active agent system.
- Keeping `AGENTS.md` on `.codex/` would create ambiguous source-of-truth behavior.

## Expected effect
- Future Codex runs should default to `.codex-lt` consistently.
- Repo-level instructions now match the user's desired active agent system.

## Verify
- Read `AGENTS.md` and confirm all Codex path references now point to `.codex-lt/`.
- Confirm the canonical-source rule is written explicitly near the top of the file.
