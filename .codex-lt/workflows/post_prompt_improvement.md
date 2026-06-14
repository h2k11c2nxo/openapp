# Post Prompt Improvement

## Mục tiêu
Chạy một vòng retrospective ngắn sau mỗi prompt đáng kể để quyết định có cần cải tiến `agent system` hay không.

## Trigger
Workflow này chạy sau mỗi prompt đáng kể hoặc mỗi task đã hoàn tất. Agent phải tự chạy workflow này trong closeout, kể cả khi user không gọi `/improve`. Kết quả có thể là:
- `no-op`
- `backlog update`
- `lesson update`
- `direct patch`
- `defect-memory update`

Không cần thông báo chi tiết trong final nếu kết quả là `no-op`. Nếu có sửa file `.codex`, phải nêu ngắn `Change` và `Log file`.

## Bước thực hiện
1. Nhìn lại prompt vừa xong và phân loại:
   - smooth
   - friction
   - repeated friction
   - user correction
   - agent-caused defect
   - new stable pattern
2. Xác định loại gap:
   - context gap
   - workflow gap
   - skill gap
   - command gap
   - review guardrail gap
   - validation/test gap
3. Chọn action theo `self_improvement.md`:
   - no-op
   - backlog
   - lesson
   - patch
4. Nếu case là `agent-caused defect`:
   - cập nhật `context/shared/agent_defect_memory.md` trước
   - capture `symptom`, `root cause`, `wrong assumption`, `missed signal`, `prevention rule`, `verify to add`
   - `no-op` không còn hợp lệ
5. Nếu action khác `no-op` hoặc case là `agent-caused defect`, tạo mới hoặc cập nhật log rõ trong `context/history/` theo `change_logging.md`.
6. Nếu chọn patch:
   - sửa delta nhỏ nhất
   - update file đúng lớp
   - log phải nêu trigger, action, files, summary, reason
7. Nếu chọn backlog:
   - thêm item mới vào `context/shared/improvement_backlog.md`
8. Nếu chọn lesson:
   - promote insight sang `context/shared/lessons_learned.md`
9. Nếu user vừa yêu cầu "update skill", "update agent", "ghi nhớ", hoặc "đúc kết kinh nghiệm":
   - ưu tiên cập nhật rule dùng chung trong `.codex/skills/context/self_improvement.md`, `lessons_learned.md`, hoặc workflow liên quan
   - bắt buộc tạo log theo `change_logging.md`

## Ownership theo agent
- `Self-Learning`: owner mặc định của retrospective, lesson/backlog/defect-memory và patch nhỏ vào agent system.
- `Analyst`: source/context/workflow gap
- `Coder`: implementation/validation/command gap
- `Reviewer`: guardrail/checklist gap
- `Test Writer`: testability/verify gap

## Mẫu mini-retro
- `Signal`: user phải nhắc lại việc gì
- `Gap`: agent system đang thiếu gì
- `Action`: no-op / backlog / lesson / patch
- `Defect memory`: new / updated / n-a
- `Files`: nơi đã cập nhật, nếu có
- `Log file`: note đã tạo hoặc cập nhật, nếu có change

## Guardrails
- Không biến mỗi prompt thành một đợt refactor hệ thống.
- Nếu chưa đủ chắc, backlog trước.
- Nếu patch rồi thì patch nhỏ, có lý do, có khả năng tái sử dụng.
- Nếu bug do agent tạo ra, tối thiểu phải cập nhật `agent_defect_memory.md`.
- Không có change mà không có log.
