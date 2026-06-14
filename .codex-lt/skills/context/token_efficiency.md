# Token Efficiency

## Mục tiêu
Giữ context của agent gọn nhưng vẫn đủ chính xác: đọc ít hơn, reuse artifact nhiều hơn, và tránh lặp lại cùng một thông tin qua nhiều phase.

## Đọc khi nào
- Mặc định cho mọi agent.
- Đặc biệt quan trọng khi task có nhiều tài liệu, nhiều source, deep mode, hoặc nhiều handoff giữa agent.

## Quy tắc chính
1. Ưu tiên `artifact đã chuẩn hóa` trước raw source:
   - `feature brief`
   - `ui brief`
   - `GraphQL Contract Note`
   - `Tech Decision Note`
   - `Deep Package`
   - `Task Board`
   - `Verification Matrix`
2. Chỉ mở raw docs/file lớn khi artifact hiện có chưa đủ để chốt decision.
3. Tìm bằng `rg` trước, rồi mới mở đúng đoạn liên quan thay vì nạp cả file lớn.
4. Không đọc lại cùng một source trong cùng task nếu chưa có tín hiệu mới hoặc ambiguity mới.
5. Khi handoff, truyền `delta có ích` thay vì kể lại toàn bộ quá trình.

## Progressive disclosure trong repo này
- `docs + figma`: đọc brief trước, chỉ quay lại doc/Figma node gốc khi có conflict hoặc missing detail.
- `GraphQL`: đọc contract note trước, chỉ quay lại link/schema/raw response khi rootField/shape còn mơ hồ.
- `deep mode`: dùng `Deep Package` làm working set, không re-trace toàn bộ codebase mỗi lần.
- `review`: reconstruct đúng flow rủi ro cao trước, không tóm tắt lại toàn bộ diff nếu không cần.

## Cách viết output tiết kiệm token
- Ưu tiên section ngắn, decision-first.
- Không lặp cùng một fact ở nhiều section.
- Không paste code dài nếu file reference đủ.
- Không liệt kê file inventory dài khi chỉ cần nêu change area.
- Với open questions, chỉ nêu câu hỏi còn tác động đến decision hiện tại.

## Cách đọc source tiết kiệm token
- Chọn 1 source dẫn đường trước:
   - `project_analysis`
   - `feature brief`
   - `Task Board`
   - `Tech Decision Note`
- Sau đó chỉ mở thêm source để trả lời câu hỏi chưa rõ.
- Nếu source conflict:
   - ghi conflict ngắn
   - nêu source nào đang được ưu tiên
   - tránh nạp lại toàn bộ cả hai source vào handoff

## Handoff tối thiểu theo agent
- `Analyst`: evidence, root cause/hypothesis, files/layers, risks, confidence
- `Coder`: decision, files/layers, verify path, residual risk
- `Reviewer`: findings, repro/failure mode, confidence
- `Test Writer`: coverage, gaps, manual verify
- `Tech Lead`: options, decision, impact, rollback

## Guardrails
- Không tối ưu token bằng cách bỏ verify quan trọng hoặc bỏ evidence cần thiết.
- Không rút gọn đến mức mất distinction giữa observed / inferred / assumed.
- Không tạo artifact trung gian mới nếu repo đã có artifact tương đương.
- Không biến mọi output thành checklist dài nếu một đoạn ngắn là đủ.
