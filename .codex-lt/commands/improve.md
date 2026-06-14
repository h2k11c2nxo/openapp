Review prompt hoặc task vừa rồi và cải tiến agent system nếu có learning bền vững:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/context/shared/lessons_learned.md`.
3. Đọc `.codex/context/shared/agent_defect_memory.md`.
4. Đọc `.codex/context/shared/improvement_backlog.md`.
5. Đọc agent `.codex/agents/self-learning.md`.
6. Đọc skill `.codex/skills/context/self_improvement.md`.
7. Đọc skill `.codex/skills/context/change_logging.md`.
8. Đọc workflow `.codex/workflows/post_prompt_improvement.md`.
9. Đọc workflow `.codex/workflows/change_logging.md`.
10. Phân loại kết quả của prompt gần nhất: smooth / friction / repeated / correction / agent-caused defect / stable pattern.
11. Chọn một hành động:
   - no-op
   - backlog update
   - lesson update
   - patch trực tiếp agent/skill/workflow/command
12. Nếu case là `agent-caused defect`, `no-op` không hợp lệ; bắt buộc cập nhật `.codex/context/shared/agent_defect_memory.md` trước khi kết thúc.
13. Nếu action khác `no-op` hoặc case là `agent-caused defect`, tạo hoặc cập nhật log rõ trong `.codex/context/history/`.

Kết quả cần có:
- Signal
- Decision
- Defect memory
- Change
- Log file nếu có
- Files touched nếu có
- Why now
