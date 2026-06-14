# 2026-04-16 State Aggregate Model Guideline

- Date: 2026-04-16
- Trigger: User asked to update/add a skill so state no longer keeps duplicated primitive fields once API returns an aggregate model such as `User(name, address, phone)`.
- Change type: skill, context
- Files touched:
  - `.codex/skills/architecture/state_flow_patterns.md`
  - `.codex/context/shared/agent_activity_status.md`
- Summary:
  - Added an explicit rule to remove duplicated primitive fields from state when a backend aggregate model already contains the same data.
  - Added a review checklist line to catch parallel storage of aggregate model plus equivalent primitive fields.
  - Updated active agent status for the skill improvement task.
- Reason:
  - Repeated implementation drift can happen when mock data starts as separate state fields and those fields are left behind after integrating the real API model.
  - This creates duplicate source of truth, stale state risk, and unnecessary mapping noise.
- Expected effect:
  - Future cubit/state work should keep the aggregate model as the single source of truth and only retain UI-only or derived fields separately.
  - Reviews have a direct checklist item to catch this regression pattern.
- Follow-up:
  - Apply the same rule when touching older screens that still keep both aggregate models and mirrored primitive fields in state.
