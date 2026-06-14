# 2026-04-15 Token Efficiency Skill

- Time: `2026-04-15 08:12:21 +0700`
- Trigger: User yêu cầu thêm skill tối ưu AI token cho các agent.
- Change type: `skill`, `agent`, `documentation`

## Files touched
- `.codex/skills/context/token_efficiency.md`
- `.claude/skills/context/token_efficiency.md`
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/test-writer.md`
- `.codex/agents/tech-lead.md`
- `.claude/agents/analyst.md`
- `.claude/agents/coder.md`
- `.claude/agents/reviewer.md`
- `.claude/agents/test-writer.md`
- `.claude/agents/tech-lead.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/test-writer.md`
- `agents/tech-lead.md`
- `AGENTS.md`

## Summary
- Thêm skill `token_efficiency` để chuẩn hóa cách đọc source, reuse artifact và handoff ngắn gọn cho mọi agent.
- Nối skill này vào read order của toàn bộ agent: `Analyst`, `Coder`, `Reviewer`, `Test Writer`, `Tech Lead`.
- Bổ sung rule workflow ngắn ở từng agent để ưu tiên `brief/note/package` trước raw source lớn.
- Cập nhật `AGENTS.md` để coi `token_efficiency` là default operating rule cho toàn hệ.
- Chỉnh lại numbering ở các file agent mirror/root sau khi chèn bước token efficiency.

## Reason
- Hệ agent đang có nhiều skill, workflow, brief và package trung gian; nếu không có kỷ luật token/context, agent dễ nạp lại cùng thông tin nhiều lần và làm handoff dài không cần thiết.

## Expected effect
- Giảm context waste khi task có nhiều tài liệu hoặc nhiều phase.
- Tăng khả năng reuse `feature brief`, `Tech Decision Note`, `Deep Package`, `Task Board`, `Verification Matrix` thay vì đọc lại raw source.
- Output của agent gọn hơn nhưng vẫn giữ evidence và verify path quan trọng.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
