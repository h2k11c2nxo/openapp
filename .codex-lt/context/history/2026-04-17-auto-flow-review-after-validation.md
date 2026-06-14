# Auto Flow Review After Validation

- Time: 2026-04-17 08:21:07 +07
- Trigger: User approved changing the auto flow after discussion that reviewer should run after validation/test artifacts exist.
- Change type: command / workflow patch
- Files touched:
  - `.codex/commands/auto.md`
  - `.codex/workflows/auto_agent_execution.md`
  - `.codex/context/history/2026-04-17-auto-flow-review-after-validation.md`
- Summary:
  - Changed `/auto` role order from `Coder -> Reviewer -> Test Writer -> Self-Learning` to `Coder -> Test Writer/Validator -> Reviewer -> Self-Learning`.
  - Updated `auto_agent_execution` so the reviewer checks code plus test/verify artifacts, validation results, and residual risk.
  - Added guardrail that reviewer should not run as final quality gate without validation/test result or a blocked reason.
- Reason: Reviewer is a stronger quality gate when it reviews implementation together with validation output instead of reviewing before tests/verification are available.
- Expected effect: Future `/auto` runs should produce clearer validation evidence before final review and reduce missed regressions.
