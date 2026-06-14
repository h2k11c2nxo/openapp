# Lessons Learned

- GraphQL call mới phải set `rootField` đúng response key, nếu không `GraphQLServiceBase` sẽ ném lỗi data null.
- Auth flow không chỉ save token; sau login/logout thường cần reset GraphQL client để token header đồng bộ.
- Đừng assume mọi screen đều khởi đầu ở `PageStatus.initial`; nhiều form/root screen default `loaded`.
- `BasePage` tự gọi `initData()` và tự xử lý loading/error overlay; đừng re-implement vòng đời này ở screen mới nếu không có lý do rõ ràng.
- `GlobalEvent` là cơ chế refresh chéo màn hình đang dùng thật trong repo; nếu feature cần sync state liên màn, kiểm tra pattern này trước.
- Với page nhận route args hoặc cần seed state ban đầu, kiểm tra xem feature gần nhất có override `buildCubit()` và `configure(...)` không.
- Repo chưa có test và chưa có mock library; test mới nên bắt đầu từ logic thuần trước widget test nặng.
- Debug GraphQL overlay hữu ích ở `dev/sit`, nhưng tab “Response” hiện không hiển thị response thật; khi debug sâu, xem log/request provider cẩn thận.
- Với taxonomy flow, `taxonomyByRoot` chỉ nên dùng để lấy root node; danh sách con thực tế phải gọi `taxonomyChildren(parentId: root.id)`.
- Nếu API profile chỉ trả taxonomy `code` như `provinceCode` hoặc `wardCode` mà UI cần `name`, ưu tiên hydrate tên bằng `taxonomyNode(code)` trong đúng feature đang dùng dữ liệu đó, thay vì preload toàn bộ cây taxonomy.
- Với field picker ở mode không cho chỉnh sửa, dùng `enabled: false` thay vì chỉ chặn `onTap`; cách này tránh lỗi `SystemContextMenu` trên iOS text input.
- Với tab activity ở profile, tab `Tất cả` không truyền `taxonomyCode`; tab activity cụ thể phải gọi lại `getProfileTags` với `taxonomyCode` và đi theo paging `pageInfo.hasNext`.
