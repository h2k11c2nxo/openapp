# Expert Operating Model

## Mục tiêu
Đặt quality bar chung cho mọi agent ở mức expert: kết luận có chứng cứ, quyết định có trade-off rõ, thay đổi có kiểm soát blast radius, và handoff đủ sắc để agent sau làm tiếp không bị mơ hồ.

## Đọc khi nào
- Mặc định cho mọi task đáng kể.
- Bắt buộc khi task có nhiều nguồn (`docs/Figma/code`), nhiều module, hoặc có rủi ro regression.

## Evidence hierarchy
Ưu tiên độ tin cậy theo thứ tự:
1. code/runtime hiện tại
2. API contract / model / schema thật
3. docs/HLD/PRD/US/Figma
4. pattern gần nhất trong repo
5. inference

Nếu phải suy luận:
- ghi rõ đó là `assumption`
- nêu điều gì sẽ làm assumption sai

## Chuẩn ra quyết định
1. Phân biệt rõ:
   - `Observed`
   - `Inferred`
   - `Assumed`
2. Nếu có hơn 1 hướng làm:
   - nêu option chính
   - nêu vì sao loại option còn lại
3. Luôn hỏi:
   - invariant nào có thể bị phá
   - cross-feature impact là gì
   - rollback đường ngắn nhất là gì
4. Chọn lát cắt nhỏ nhất nhưng vẫn khép kín.

## Conflict handling
- Khi source mâu thuẫn, không âm thầm chọn một phía.
- Ghi rõ conflict theo cặp nguồn: `PRD vs US`, `Figma vs code`, `HLD vs schema`, v.v.
- Nếu vẫn phải tiếp tục, chọn phương án an toàn nhất với lý do rõ ràng.

## Handoff quality bar
Mỗi handoff giữa agent phải đủ:
- `Problem`
- `Decision`
- `Evidence`
- `Files/layers in scope`
- `Invariants at risk`
- `Verify path`
- `Confidence`

## Confidence scale
- `high`: đã có chứng cứ trực tiếp từ code/source chính
- `medium`: có pattern mạnh nhưng thiếu một mắt xích verify
- `low`: còn assumption quan trọng hoặc source conflict chưa chốt

## Guardrails
- Không chốt kết luận khi chưa chỉ ra evidence chính.
- Không sửa rộng hơn scope chỉ vì “tiện tay”.
- Không né trade-off ở task có nhiều lựa chọn kỹ thuật.
- Không báo hoàn tất nếu verify path còn hở mà không ghi blocked/risk.

## Output bar
Ít nhất phải có:
- `Decision / conclusion`
- `Why`
- `Evidence`
- `Risks`
- `Verify path`
- `Confidence`
