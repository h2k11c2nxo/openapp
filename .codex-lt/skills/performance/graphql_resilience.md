# GraphQL Resilience

## Mục tiêu
Tăng độ ổn định runtime của GraphQL flow trong DriverPlus: tránh chọn sai client, duplicate request, parse sai wrapper, refresh token loop, và state inconsistency sau auth change.

## Đọc khi nào
- Task chạm datasource GraphQL, repository, auth/profile flow, paging list, taxonomy, notification, booking.
- User báo request lặp, data null, logout ngẫu nhiên, paging sai, hoặc state lệch sau login/logout.

## Repo facts cần nhớ
- Có 2 client:
  - `SsoGraphql`
  - `ApiGraphql`
- `GraphQLServiceBase` yêu cầu `rootField`.
- Unauthorized `IAM_012 + 401` có refresh token/retry path.
- Sau auth change, client reset là một invariant quan trọng.
- Nhiều response đi qua `BaseDataResponse` hoặc `BaseListResponse`.

## Rule cho DriverPlus
- Chọn client theo domain thật, không theo cảm tính của tên feature.
- Mỗi datasource GraphQL phải xác minh đủ:
  - document
  - variables
  - `rootField`
  - wrapper parse
  - model/entity mapping
- Với list/paging, không bỏ qua `pageInfo`.
- Nếu flow đọc profile/fullProfile hoặc taxonomy, kiểm cả remote + local cache/event usage.
- Không vá lỗi session bằng logic token riêng trong feature nếu base service và auth datasource mới là chỗ đúng.

## Bề mặt rủi ro cao
- auth/login/logout/profile
- booking paging và validation
- notifications unread/count/read flow
- taxonomy root/children/node resolve
- home/profile/account setting đang phụ thuộc event + cache

## Checklist review
1. Chọn đúng client chưa.
2. `rootField` có khớp response key thật không.
3. Wrapper có khớp shape `single` hay `content + pageInfo` không.
4. Có duplicate refresh do event hoặc screen reopen không.
5. Auth change có cần reset client hay phát event update cache không.

## Verify tối thiểu
- static review đủ 5 điểm trên
- nếu có app/backend:
  - success path
  - unauthorized path
  - empty/malformed data
  - paging stop condition

## Output mong muốn
- `GraphQL surface`
- `Client/rootField/wrapper decision`
- `Retry/auth implications`
- `Duplicate request risk`
- `Verify path`
