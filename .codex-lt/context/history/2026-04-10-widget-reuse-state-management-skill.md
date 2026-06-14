# 2026-04-10 Widget Reuse And State Management Skill Update

- Time: `2026-04-10 15:08:08 +0700`
- Trigger: User yêu cầu thêm `reusability_widget_skill` và bổ sung guidance về state management cho coder.
- Change type: `skill`, `agent`, `documentation`

## Files touched
- `.codex/skills/implementation/reusability_widget_skill.md`
- `.codex/skills/architecture/state_flow_patterns.md`
- `.codex/agents/coder.md`
- `agents/coder.md`
- `AGENTS.md`

## Summary
- Thêm skill mới cho reusable widget extraction/composition để coder quyết định đúng lúc nên tách widget dùng lại.
- Nâng cấp `state_flow_patterns` thành guideline state management rõ hơn cho page state, section state, derived state và ephemeral UI state.
- Wire cả hai skill vào `Coder` agent để được dùng trực tiếp trong read order và workflow.
- Đồng bộ tài liệu entrypoint ở `agents/coder.md` và `AGENTS.md`.

## Reason
- Repo đã có nhiều task UI/state phức tạp; coder cần rule rõ để tránh duplicate widget API, duplicate source of truth và state placement sai layer.

## Expected effect
- Coder sẽ nhất quán hơn khi quyết định extract widget.
- Các thay đổi liên quan Cubit/page flow sẽ bám một guideline state management thống nhất.
- Tài liệu sử dụng ở root và agent-level không còn lệch nhau.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
