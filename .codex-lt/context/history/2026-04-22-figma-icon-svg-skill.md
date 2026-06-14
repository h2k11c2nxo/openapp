# Figma Icon SVG Skill

- Date: 2026-04-22
- Time: 2026-04-22 17:06:00 +0700
- Trigger: user requested a dedicated skill to extract exact SVG icons from Figma MCP after incorrect icon selection in an amenity-icon task
- Change type: skill / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/skills/analysis/figma_icon_svg_extraction.md`
  - `.codex-lt/context/history/2026-04-22-figma-icon-svg-skill.md`

## Summary
- Added a dedicated `.codex-lt` skill for extracting exact icon SVG assets from Figma MCP into `assets/icons/`.
- Encoded an `exact SVG or stop` rule so future agents do not silently replace Figma icons with similar local repo icons.
- Included a DriverPlus-specific example using the provided Figma node `4512:31187`.

## Reason
- Generic Figma analysis guidance was not strict enough for the icon-download use case.
- DriverPlus needs a reusable workflow for SVG icon extraction because the repo already stores icon assets in `assets/icons/` and uses `flutter_svg`.

## Expected effect
- Future icon-extraction tasks should resolve to exact SVGs from MCP more reliably.
- Agents should stop earlier when a node is still composite/fragmented instead of inventing a fallback asset.

## Verify
- Read the new skill file and confirm it documents:
  - node resolution
  - exportable-child descent
  - asset URL download
  - SVG verification
  - no-fallback guardrail
