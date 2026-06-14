# Review Checklist

## Mục tiêu
Review theo hướng phát hiện bug, regression, missing tests và vi phạm convention của Flutter project hiện tại. Ưu tiên hành vi trước style.

## Cách trả kết quả
- Findings đi trước, sắp theo mức độ nghiêm trọng.
- Mỗi finding nên chỉ rõ file, dòng hoặc khu vực ảnh hưởng.
- Nếu không có finding, nói rõ điều đó và nêu testing gap còn lại.

## Checklist

### Kiến trúc
- Đã detect architecture hiện tại chưa: clean, feature-first, MVVM, Bloc/Cubit, Riverpod, Provider, GetX, package-first hoặc mix.
- Flow có giữ đúng dependency direction/convention của architecture đó không.
- Page/Screen/View và state holder có theo pattern lân cận không.
- Có local datasource/cache nào bị bỏ quên không.
- Nếu page cần seed data, route/provider/controller/viewmodel injection có đúng không.

### State flow
- Loading/error/empty/retry state có được dùng đúng convention hiện tại không.
- Timer/subscription/debounce có được cleanup không.
- Event bus/provider invalidation/stream/listener có bị duplicate hoặc không hủy không.

### GraphQL và data
- Nếu dùng GraphQL, `rootField` và response shape có đúng không.
- Nếu có nhiều API client, chọn đúng client/context chưa.
- Document, datasource, model mapping có khớp nhau không.
- Có dựa vào field chưa được query không.
- Auth-related change có cần reset client không.

### DI và routing
- Class mới có được register đúng không.
- Route mới có update đúng file nguồn không.
- Có dấu hiệu sửa generated file bằng tay không.
- Có quên build_runner sau annotation/route/freezed/json change không.

### UI/UX
- Loading, error, retry, empty state đúng chưa.
- Overlay loading có vô tình bật ở load-more/search không.
- Dialog/bottom sheet có được gọi từ page/state thay vì navigator helper không.
- Navigation/back flow có hợp lý không.

### Localization và assets
- Text mới có đi qua localization không.
- Có update cả `vi.json` và `en.json` không.
- Assets mới có nằm trong path đã khai báo không.
- Có vô tình thêm hardcoded Vietnamese mới không.

### Regression
- Offline/network failure có được xử lý không.
- Auth/token refresh có bị ảnh hưởng không.
- List, paging, empty state, retry có được giữ đúng không.
- Debug-only behavior có vô tình rò sang prod không.

### Test và verify
- Có test hoặc manual verification đủ cho phạm vi thay đổi không.
- Nếu không có test, có ghi rõ risk không.
