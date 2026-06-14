# Performance Skill Skeletons

- Date: 2026-04-22
- Time: 2026-04-22 15:29:58 +0700
- Trigger: user asked to create skeletons for performance optimization and crash-prevention skills, tailored to DriverPlus
- Change type: skill / context
- Files touched:
  - `.codex/context/shared/agent_activity_status.md`
  - `.codex/context/history/2026-04-22-performance-skill-skeletons.md`
  - `.codex/skills/performance/flutter_runtime_performance.md`
  - `.codex/skills/performance/cubit_lifecycle_safety.md`
  - `.codex/skills/performance/async_ui_safety.md`
  - `.codex/skills/performance/media_image_memory.md`
  - `.codex/skills/performance/graphql_resilience.md`
  - `.codex/skills/performance/bootstrap_startup_hardening.md`
  - `.codex/skills/quality/crash_prevention_checklist.md`
  - `.codex/skills/quality/production_observability.md`

## Summary
- Added a new `.codex/skills/performance/` group for runtime optimization and crash hardening.
- Added 6 performance skill skeletons and 2 quality skill skeletons with DriverPlus-specific failure modes, trace order, and verify expectations.
- Tuned guidance around:
  - `BasePage` / `BaseCubit`
  - `GlobalEvent`
  - dual GraphQL clients
  - media upload/image memory
  - startup/bootstrap path
  - production-safe observability

## Reason
- Existing skill set covered architecture and validation well, but lacked dedicated guidance for performance and runtime crash prevention.
- DriverPlus has repo-specific runtime risks that are stable enough to encode as reusable skills.

## Expected effect
- Future agents can choose a focused runtime-hardening skill instead of overloading generic analysis/review skills.
- Performance and crash-prevention work should become more systematic and less dependent on ad hoc trace each turn.

## Verify
- Read each new skill file and confirm it references real DriverPlus runtime surfaces instead of generic Flutter-only advice.
- Confirm change logging and agent activity updates were written in the same turn.
