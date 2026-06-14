# Lesson Learned

## Mục tiêu
Lưu những bài học bền vững của repo để Codex agent sau không lặp lại cùng một lỗi.

## Nơi lưu
- Ưu tiên `.codex/context/shared/lessons_learned.md`.
- Nếu task đang ở giai đoạn điều tra, có thể ghi tạm ở `.codex/context/history/` rồi chốt lại vào `shared/` khi xác minh xong.

## Chỉ ghi khi
- Là pitfall lặp lại hoặc rule repo-specific.
- Có nguyên nhân và hành động tránh lỗi đủ rõ.
- Có giá trị cho nhiều task sau.

## Không ghi khi
- Chỉ là trạng thái tạm thời của một bug.
- Chỉ áp dụng cho một branch hoặc một commit ngắn hạn.
- Nội dung đã hiển nhiên trong code hoặc README.
- Mới chỉ là tín hiệu cải tiến system nhưng chưa đủ bền vững.

## Chủ đề đáng ưu tiên ở repo này
- `rootField`, GraphQL client selection, token refresh/reset client.
- `BasePage` / `BaseCubit` lifecycle.
- `GlobalEvent` refresh pattern.
- `buildCubit()` override / `configure(...)`.
- Codegen discipline.
- Localization debt hoặc tooling nuance.

## Nguyên tắc
- Ngắn, cụ thể, không lan man.
- Deduplicate bài học cũ trước khi thêm.
- Nếu lesson kéo theo command bắt buộc, ghi luôn command đó.
- Nếu insight chưa đủ chín, đưa vào `context/shared/improvement_backlog.md` thay vì ép ghi vào lessons.
- Mỗi lần thêm hoặc sửa lesson, cập nhật log rõ ở `context/history/` với lý do promote và file đã chạm.
