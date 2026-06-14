# Self Improvement

## Mục tiêu
Giúp agent tự retrospective sau mỗi prompt đáng kể, rồi cải tiến `agent`, `skill`, `workflow`, `command`, `lessons` hoặc `backlog` theo cách có kiểm soát thay vì vá ngẫu hứng.

## Đọc khi nào
- Sau mỗi prompt đáng kể hoặc sau mỗi task đã hoàn tất.
- Khi user sửa lại cách làm, yêu cầu lặp lại nhiều lần, hoặc nhắc về một thiếu sót của agent system.
- Khi user nói rõ đây là lỗi hoặc regression do lần sửa trước của agent tạo ra.
- Khi thấy có friction lặp lại: thiếu workflow, thiếu brief, thiếu skill, thiếu guardrail, thiếu verify path.
- Khi một cách làm mới đã đủ rõ để chuẩn hóa.

## Rule universal sau mỗi prompt
- Với mọi prompt đáng kể, agent phải tự chạy mini-retro trước khi kết thúc turn, kể cả khi user không gọi `/improve`.
- Nếu không có learning tái sử dụng được, kết quả hợp lệ là `no-op` và không cần sửa file.
- Nếu user phải nhắc lại rule, sửa hướng làm, hoặc báo regression do agent gây ra, không được bỏ qua mini-retro.
- Nếu là `agent-caused defect`, `no-op` không hợp lệ; phải cập nhật `agent_defect_memory.md`.
- Ưu tiên ghi lesson theo hướng dùng chung, tránh overfit vào một màn hình hoặc một prompt quá cụ thể.
- Chỉ patch agent/skill/workflow/command khi rule đủ rõ và có thể giúp nhiều prompt sau.

## Câu hỏi retrospective bắt buộc
1. Prompt vừa rồi có “trơn tru” không hay bị vướng?
2. Vướng ở đâu:
   - thiếu context
   - thiếu workflow
   - thiếu orchestration (task split/ownership/dependency)
   - thiếu skill
   - thiếu command entry point
   - thiếu guardrail review
   - thiếu verify/test guidance
   - overfit vào trường hợp cũ
3. Vấn đề này là:
   - one-off
   - lặp lại
   - repo-specific và bền vững
   - agent-caused defect
4. Cải tiến nhỏ nhất nhưng hữu ích nhất là gì?

## Luồng bắt buộc khi fix lỗi do agent tạo ra
Khi user đang yêu cầu sửa một lỗi, regression hoặc quyết định sai do lần sửa trước của agent tạo ra:
1. Không được kết thúc retrospective bằng `no-op`.
2. Phải ghi hoặc cập nhật `.codex/context/shared/agent_defect_memory.md`.
3. Phải capture tối thiểu:
   - `Symptom`
   - `Root cause`
   - `Wrong assumption`
   - `Missed signal`
   - `Prevention rule`
   - `Verify to add`
4. Nếu prevention đã rõ và có thể tái sử dụng ngay:
   - promote sang `lessons_learned.md`
   - hoặc patch trực tiếp `agent/skill/workflow/command`
5. Nếu prevention chưa đủ rõ, vẫn phải cập nhật `agent_defect_memory.md`, sau đó mới được đưa backlog.

## Quyết định hành động

### 1. No-op
Chọn khi:
- prompt trơn tru
- không có learning nào có thể tái sử dụng
- issue chỉ là one-off

Không hợp lệ nếu case là `agent-caused defect`.

### 2. Ghi vào backlog
Chọn khi:
- có tín hiệu cải tiến hợp lý
- nhưng chưa đủ dữ kiện để sửa system ngay
- hoặc sợ overfit nếu patch trực tiếp

Nơi lưu:
- `.codex/context/shared/improvement_backlog.md`
- Đồng thời ghi log rõ vào `.codex/context/history/`.

### 3. Ghi lesson learned
Chọn khi:
- insight đã đủ bền vững
- áp dụng cho nhiều prompt sau
- là repo-specific rule hoặc pitfall rõ ràng

Nơi lưu:
- `.codex/context/shared/lessons_learned.md`
- Đồng thời ghi log rõ vào `.codex/context/history/`.

### 4. Patch trực tiếp agent/skill/workflow/command
Chọn khi:
- gap đã rõ
- thay đổi nhỏ, cục bộ, dễ chứng minh
- sẽ giúp nhiều prompt sau ngay lập tức

Nếu patch trực tiếp:
- ưu tiên delta nhỏ
- bắt buộc ghi log rõ vào `context/history/`

## Quy tắc log bắt buộc
- Mọi action khác `no-op` đều phải tạo mới hoặc cập nhật một log trong `context/history/`.
- Log phải nêu rõ: trigger, action, file touched, summary, reason.
- Nếu thay đổi mirror giữa `.codex/` và `.claude/`, log phải nêu cả hai phía.

## Nơi có thể cập nhật
- `skills/<group>/*.md`: khi thiếu domain knowledge hoặc guardrail chuyên biệt
- `agents/*.md`: khi role/read order/workflow của agent còn thiếu
- `commands/*.md`: khi thiếu entry point hoặc output contract
- `workflows/*.md`: khi thiếu trình tự làm việc theo scenario
- `context/shared/agent_defect_memory.md`: khi user đang bắt sửa lỗi do agent tạo ra hoặc vừa phát hiện regression do agent gây ra
- `context/shared/lessons_learned.md`: khi có lesson bền vững
- `context/shared/improvement_backlog.md`: khi mới là tín hiệu chưa đủ chín
- `context/history/*.md`: khi vừa có structural change đáng nhớ

## Không được làm
- Không patch system chỉ vì một prompt wording rất đặc thù.
- Không nhân đôi cùng một rule ở `lessons`, `backlog`, `workflow` nếu không cần.
- Không rewrite agent system lớn khi chỉ cần thêm 1 guardrail nhỏ.
- Không tự tạo thêm “quá nhiều framework” khiến context nặng mà ít giá trị.

## Dấu hiệu nên patch ngay
- user phải nhắc lại cùng một rule lần thứ hai
- nhiều task gần nhau gặp cùng một friction
- đã có pattern rõ trong repo nhưng agent chưa biết tận dụng
- review phát hiện thiếu guardrail có thể chuẩn hóa

## Dấu hiệu chỉ nên đưa vào backlog
- mới có một tín hiệu nhỏ
- còn mơ hồ giữa nhiều cách thiết kế
- cần thêm 1-2 prompt nữa để xác nhận

## Output ngắn khuyến nghị
- `Signal`
- `Decision`: no-op / backlog / lesson / patch
- `Defect memory`: new / updated / n-a
- `Change`
- `Log file`
- `Why now`

## Guardrails
- Ưu tiên cải tiến “nhỏ nhưng bền”.
- Nếu chưa chắc, backlog trước rồi mới promote.
- Mỗi prompt đều nên chạy retrospective ngắn, nhưng đa số có thể kết thúc bằng `no-op`.
- Riêng `agent-caused defect`, phải để lại prevention artifact trong `agent_defect_memory.md`.
- Không có change mà không có log.
