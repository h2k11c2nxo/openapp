# Self-Learning Agent

- Time: 2026-04-17 08:16:55 +07
- Trigger: User requested creating an Agent self learning inside this project's `.codex`.
- Change type: agent / command / workflow patch
- Files touched:
  - `.codex/agents/self-learning.md`
  - `.codex/commands/improve.md`
  - `.codex/workflows/post_prompt_improvement.md`
  - `.codex/context/history/2026-04-17-self-learning-agent.md`
- Summary:
  - Added a dedicated `Self-Learning` agent contract for post-prompt retrospective, reusable lessons, defect memory, backlog, and small agent-system patches.
  - Updated `/improve` to read the new agent file as its role contract.
  - Updated `post_prompt_improvement` ownership so `Self-Learning` is the default owner of retrospective and learning artifacts.
- Reason: The self-learning behavior existed as skill/workflow instructions, but did not yet have a first-class agent role in `.codex/agents`.
- Expected effect: Future self-learning runs have a clear agent identity, read order, workflow, decision rules, guardrails, and output contract.
