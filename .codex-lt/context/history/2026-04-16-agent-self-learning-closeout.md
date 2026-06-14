# Agent Self-Learning Closeout

- Time: 2026-04-16 15:56:24 +07
- Trigger: User requested updating the agent self-learning behavior into `.codex` after asking for an automation that summarizes learnings after each prompt.
- Change type: skill / workflow / command patch
- Files touched:
  - `.codex/skills/context/self_improvement.md`
  - `.codex/workflows/post_prompt_improvement.md`
  - `.codex/commands/auto.md`
  - `.codex/context/history/2026-04-16-agent-self-learning-closeout.md`
- Summary:
  - Added a universal closeout rule requiring mini-retro after every significant prompt, even when `/improve` is not explicitly invoked.
  - Clarified that `no-op` is valid only when there is no reusable learning, and invalid for agent-caused defects.
  - Updated `/auto` to always run the post-prompt mini-retro before finishing.
- Reason: Make the self-learning loop persistent in repo-local Codex instructions instead of relying only on a suggested automation prompt.
- Expected effect: Future agents should consistently capture reusable lessons, defect prevention rules, or backlog items after meaningful prompts while avoiding unnecessary file changes for true no-op cases.
