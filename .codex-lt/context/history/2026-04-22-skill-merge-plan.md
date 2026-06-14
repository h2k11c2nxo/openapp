# Skill Merge Plan

- Date: 2026-04-22
- Time: 2026-04-22 15:43:00 +0700
- Trigger: user asked for a concrete merge plan and requested the skill set to be patched to reduce overlap
- Change type: skill / context

## Merge strategy
- Keep file names that are already used widely in `AGENTS.md`, agent read-order, and user prompts whenever possible.
- Avoid deleting files immediately because the repo already references skill names directly.
- Convert overlapped files into thin alias files that point to a canonical skill.
- Move only the non-overlapping guidance into the canonical file.

## Planned merges

### 1. Analysis trace
- Keep: `.codex/skills/analysis/analyze_code.md`
- Alias: `.codex/skills/analysis/deep_project_understanding.md`
- Reason: `deep_project_understanding` is a deeper execution mode of code analysis, not a separate concern.

### 2. Multi-source feature analysis
- Keep: `.codex/skills/analysis/feature_business_analysis.md`
- Alias: `.codex/skills/analysis/project_docs_intelligence.md`
- Reason: both skills normalize PRD/US/HLD/Figma into a shared source of truth; orchestration should become a mode inside the canonical feature-analysis skill.

### 3. GraphQL source-to-implementation
- Keep: `.codex/skills/architecture/graphql_pattern.md`
- Alias: `.codex/skills/analysis/graphql_link_analysis.md`
- Reason: link-based contract extraction is an input mode for the same GraphQL implementation path.

### 4. Bootstrap and startup hardening
- Keep: `.codex/skills/architecture/bootstrap_flavors.md`
- Alias: `.codex/skills/performance/bootstrap_startup_hardening.md`
- Reason: startup hardening belongs to the same bootstrap/flavor surface in DriverPlus.

### 5. Verification and crash hardening
- Keep: `.codex/skills/quality/validator.md`
- Alias: `.codex/skills/quality/crash_prevention_checklist.md`
- Reason: crash-prevention checklist is a verification lens rather than a separate workflow.

## Files touched
- `.codex/context/shared/agent_activity_status.md`
- `.codex/context/history/2026-04-22-skill-merge-plan.md`
- `.codex/skills/analysis/analyze_code.md`
- `.codex/skills/analysis/deep_project_understanding.md`
- `.codex/skills/analysis/feature_business_analysis.md`
- `.codex/skills/analysis/graphql_link_analysis.md`
- `.codex/skills/analysis/project_docs_intelligence.md`
- `.codex/skills/architecture/bootstrap_flavors.md`
- `.codex/skills/architecture/graphql_pattern.md`
- `.codex/skills/performance/bootstrap_startup_hardening.md`
- `.codex/skills/quality/crash_prevention_checklist.md`
- `.codex/skills/quality/validator.md`

## Expected effect
- Lower skill-selection friction while preserving backwards compatibility with current repo references.
- Reduce duplicated guidance across analysis, bootstrap, GraphQL, and verification.
- Keep future refactors simple because alias files preserve old skill names.
