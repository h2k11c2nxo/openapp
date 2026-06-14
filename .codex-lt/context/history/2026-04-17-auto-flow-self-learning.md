# Auto Flow Self-Learning Phase

- Time: 2026-04-17 08:19:14 +07
- Trigger: User requested updating the auto flow after adding the project-local `Self-Learning` agent.
- Change type: command / workflow patch
- Files touched:
  - `.codex/commands/auto.md`
  - `.codex/workflows/auto_agent_execution.md`
  - `.codex/context/history/2026-04-17-auto-flow-self-learning.md`
- Summary:
  - Updated `/auto` to read `.codex/agents/self-learning.md` and include `Self-Learning` as the final phase after Test Writer.
  - Updated `auto_agent_execution` so closeout hands task context to `Self-Learning`, which then chooses `no-op`, backlog, lesson, defect-memory, or patch.
  - Added guardrail that `Self-Learning` must be considered in every auto flow, even when it ends as `no-op`.
- Reason: The self-learning agent should be part of the end-to-end auto workflow, not only available through `/improve`.
- Expected effect: Future `/auto` runs consistently include retrospective and reusable learning capture without forcing unnecessary file changes when there is no material learning.
