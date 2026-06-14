# Production Observability

## Mục tiêu
Tăng khả năng phát hiện và trace performance/crash regression trong DriverPlus mà không làm log trở nên nhiễu hoặc đẩy logic debug vào sai layer.

## Đọc khi nào
- Task chạm flow khó tái hiện, production-only bug, crash ngẫu nhiên, hoặc runtime regression chưa có signal rõ.
- Cần bổ sung log/breadcrumb/trace point để hỗ trợ điều tra sau release.

## Repo facts cần nhớ
- Repo đã có logger wrapper.
- Bootstrap có `runZonedGuarded`.
- GraphQL base service đã log request/response theo convention riêng.
- Có debug-only GraphQL tooling ở `dev/sit`, không nên nhầm với production observability.

## Rule cho DriverPlus
- Thêm log ở boundary có ý nghĩa:
  - bootstrap branch
  - auth state transition
  - GraphQL retry/logout
  - media upload boundary
  - booking step/action boundary
- Không spam log trong widget build hoặc loop item.
- Không log dữ liệu nhạy cảm như token, thông tin cá nhân đầy đủ, hoặc payload không cần thiết.
- Nếu một failure đã có signal đủ ở `GraphQLServiceBase`, đừng thêm log trùng ở mọi feature dưới.

## Khi nào nên thêm signal
- Có race condition khó tái hiện.
- Có multiple branch state nhưng chưa biết đang rẽ vào đâu.
- Có retry/refresh/logout path khó phân biệt.
- Có crash bề mặt rộng mà analyzer không bắt được.

## Khi nào không nên
- Chỉ để “cho chắc”.
- Log toàn bộ state mỗi lần emit.
- Log trong `build()` hoặc render loop.
- Duplicate log ở nhiều layer cho cùng một event.

## Output mong muốn
- `Signal gap`
- `Recommended log/breadcrumb points`
- `Sensitive data constraints`
- `Expected debugging value`
