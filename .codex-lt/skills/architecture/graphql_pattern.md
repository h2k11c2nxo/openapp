# GraphQL Pattern

## Mục tiêu
Giữ mọi thay đổi GraphQL đúng với cách Flutter project hiện tại tổ chức document/query, client, variables, response parsing, paging và auth refresh.

## Khi nguồn đến từ link docs
- Nếu task xuất phát từ link hoặc screenshot của GraphQL docs, đọc `analysis/graphql_link_analysis.md` trước.
- Chỉ áp dụng pattern file này sau khi đã chốt được `operation`, `rootField`, `response shape` và `wrapper choice` từ source document đó.

## GraphQL source-document mode
- Nếu đầu vào là link docs, screenshot playground, schema explorer hoặc user paste query:
  1. Trích xuất `operation`
  2. Trích xuất `variables`
  3. Xác định `rootField`
  4. Ghi `response shape`
  5. Đánh dấu phần nào là `observed`, `inferred`, `unknown`
- Tạo `GraphQL Contract Note` tối thiểu:
  - operation
  - variables
  - rootField
  - success payload shape
  - paging shape nếu có
  - error shape nếu có
- Sau đó mới map vào:
  - document file
  - `GraphqlRootKeys`
  - datasource
  - wrapper parse
  - repository/entity mapping
- Nếu link không truy cập được, dùng screenshot/paste của user như source tạm và nói rõ certainty.

## Vị trí chuẩn
Detect project pattern trước:
- Query colocated theo feature hay gom trong `data/graphql_documents`.
- Client dùng `graphql_flutter`, Ferry, Artemis, custom GraphQL service hay generated SDK.
- Response parse qua DTO/model thủ công, generated types, repository hoặc service layer.

Với repo này:
- Document: `lib/data/graphql_documents/*.dart`
- Root key: `lib/data/graphql_root_keys/graphql_root_keys.dart`
- Client base: `lib/core/services/graphql_service/graphql_service_base.dart`
- Concrete clients: `ApiGraphql`, `SsoGraphql`
- Datasource: `lib/data/datasources/**`

## Chọn client
- `SsoGraphql`: auth, profile, token-related flow.
- `ApiGraphql`: business domain như booking, garage, vehicle, notifications.
- Không chọn client theo cảm tính; nhìn feature gần nhất hoặc endpoint trong `F`.

Ở project khác, chọn client theo endpoint/context hiện có, không áp tên `ApiGraphql/SsoGraphql`.

## Pattern chuẩn
1. Đặt document/query theo convention project.
2. Truyền variables đúng contract docs/schema.
3. Chọn client/endpoint/context đúng domain.
4. Parse response theo wrapper/generated type hiện có.
5. Với custom service có `rootField`, truyền đúng key thật trong response.
6. Map model/entity/view data theo architecture hiện tại.

## Chuẩn Base Response (bắt buộc)
### Chọn đúng wrapper
- Single object hoặc action response: dùng `BaseDataResponse<T>`.
- Danh sách có `content + pageInfo`: dùng `BaseListResponse<R, E>` (bên trong là `BasePagingDataResponse<R, E>`).
- Không trộn lẫn hai kiểu trên trong cùng một API parse path.

### Pattern datasource
- Single:
  - `fromJson: (js) => BaseDataResponse<Model>.fromJson(js, (e) => Model.fromJson(e as Map<String, dynamic>))`
- Paging:
  - `fromJson: (js) => BaseListResponse<Model, Entity>.fromJson(js, (e) => Model.fromJson(e))`

### Pattern repository
- Single:
  - `final result = await remote.call(...);`
  - `return result.data?.toEntity();`
- Paging:
  - `final result = await remote.list(...);`
  - `return result.data?.toEntity(); // BasePagingDataEntity<E>`

## Repo tuning: DriverPlus
- Đừng chỉ nhìn document; luôn đối chiếu thêm:
  - datasource tương ứng trong `lib/data/datasources/**`
  - `GraphqlRootKeys`
  - response wrapper model trong `lib/data/models/response/**`
- `GraphQLServiceBase`:
  - bắt buộc `rootField`
  - log request/response
  - retry sau refresh token cho `IAM_012 + 401`
  - phát `logout` qua `GlobalEvent` nếu refresh không cứu được
- Auth/profile flow dùng `SsoGraphql`; phần lớn booking/garage/vehicle/notification dùng `ApiGraphql`.
- Sau auth state change, repo có reset cả `ssoGraphql` lẫn `apiGraphql`; đừng vá workaround ở feature repository nếu lỗi nằm ở auth datasource.
- Taxonomy là pattern GraphQL dùng lặp:
  - lấy root qua `taxonomyByRoot(rootType)`
  - lấy children bằng `taxonomyChildren(parentId)`
  - khi chỉ có `code` nhưng UI cần label, resolve node hoặc hydrate trong feature đang dùng
- Với profile/business editor, skill nên nhớ đây là flow có cả:
  - taxonomy root/children
  - paging `getProfileTags`
  - enrichment by tag id
  - update profile full
  - upload media qua endpoint riêng
- Không suy luận wrapper theo tên API. Xem shape thật:
  - list kiểu `content + pageInfo` thì dùng `BaseListResponse`
  - single/action dùng `BaseDataResponse`

## Chuẩn Paging end-to-end
### Document tối thiểu
- Query list phải lấy đủ:
  - `content { ...fields }`
  - `pageInfo { page size totalElements totalPages first last hasNext hasPrevious }`

### Mapping chuẩn
- Data model: `BasePagingDataResponse<R, E>` + `BasePageInfoResponse`.
- Domain: `BasePagingDataEntity<E>` + `BasePageInfoEntity`.
- Presentation:
  - Ưu tiên đọc `pageInfo.hasNext`.
  - Nếu backend chưa ổn định `hasNext`, có thể fallback tính theo `totalElements` và số phần tử đã load (phải ghi rõ assumption).

### Guardrails paging
- Không parse list response bằng `BaseDataResponse<List<...>>` nếu API trả `content/pageInfo`.
- Không bỏ qua `pageInfo` khi màn có load-more/infinite-scroll.
- Không tính `hasNext` theo cảm tính; ưu tiên signal từ backend.
- Không trả raw response model ra domain/presentation.

## Quy ước custom GraphQL service của repo này
- `rootField` là bắt buộc với mọi `query()` và `mutate()`.
- Unauthorized `IAM_012 + 401` được xử lý ở `GraphQLServiceBase`; không re-implement refresh token ở feature.
- Query mặc định `FetchPolicy.networkOnly`.
- Debug overlay chỉ hữu ích ở `dev` và `sit`.
- Sau login/logout, flow auth đang reset GraphQL client để token header đồng bộ.

## Taxonomy convention
- `taxonomyByRoot(rootType)` dùng để lấy root node của một taxonomy family.
- Khi cần danh sách option con, gọi tiếp `taxonomyChildren(parentId: root.id)`; đừng assume `taxonomyByRoot` đã đủ dữ liệu cho dropdown.
- Khi backend chỉ trả taxonomy `code` nhưng UI cần label, dùng `taxonomyNode(code)` để resolve node đơn lẻ.
- Nếu user yêu cầu scope hẹp cho một feature, giữ việc resolve taxonomy node trong feature đó trước; không mở rộng refactor shared flow nếu chưa cần.

## Khi thêm document mới
- Giữ naming rõ: `getXxx`, `createXxx`, `updateXxx`, `deleteXxx`.
- Nếu operation được dùng nhiều nơi, thêm key vào `GraphqlRootKeys`.
- Theo style hiện có, document nên có cả nhánh success output và `... on ErrorResponse`.
- Query field nào dùng ở model/UI thì phải có mặt trong document; đừng dựa vào field “ngầm”.

## Những lỗi hay gặp
- Sai `rootField` nên `data[rootField]` bị null.
- Chọn nhầm `ApiGraphql` và `SsoGraphql`.
- Mapping response model không khớp shape thật của GraphQL output.
- Quên parse `pageInfo` hoặc cờ `hasNext`.
- Dùng nhầm wrapper (`BaseDataResponse` vs `BaseListResponse`).
- Quên reset client sau thay đổi auth state.

## Verify tối thiểu
- Confirm operation name và `rootField`.
- Confirm chọn đúng wrapper parse (single/list).
- Confirm response model parse được.
- Với list: confirm `content` + `pageInfo` map đúng và luồng load-more dừng đúng khi hết trang.
- Confirm flow error vẫn đi về error handler/state holder hiện có.
- Nếu debug bằng overlay, nhớ rằng tab “Response” hiện không show response data thật.
- Nếu task chạm auth/profile, confirm có cần reset GraphQL client hoặc refresh local cache/profile event không.
