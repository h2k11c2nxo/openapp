# Technology Library Selection Skill

- Time: 2026-04-17 08:48:01 +07
- Trigger: User requested adding a skill so Tech Lead can propose technology/library when a task requires capability not yet imported into the project.
- Change type: skill / agent patch
- Files touched:
  - `.codex/skills/architecture/technology_library_selection.md`
  - `.codex/agents/tech-lead.md`
  - `.codex/skills/architecture/tech_lead_decision.md`
  - `.codex/context/history/2026-04-17-technology-library-selection-skill.md`
- Summary:
  - Added a dedicated skill for technology/library selection in Flutter projects.
  - Updated Tech Lead read order and workflow to use the skill when capability is missing from current dependencies/patterns.
  - Added guardrails requiring inspection of `pubspec.yaml`, imports, wrappers, compatibility, license, maintenance, build/codegen impact, and rollback.
- Reason: Existing Tech Lead guidance mentioned library trade-offs but lacked a concrete workflow for "not imported yet" capabilities.
- Expected effect: Future Tech Lead decisions should propose new technology only after checking existing project capabilities and evaluating reuse/native/add-library/custom/backend-service options.
