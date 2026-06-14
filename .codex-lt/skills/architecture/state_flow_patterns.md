# State Flow Patterns

## Mục tiêu
Viết và review state management đúng với pattern thật của Flutter project: Bloc/Cubit, Riverpod, Provider, GetX, ViewModel, StatefulWidget hoặc pattern riêng; giữ ranh giới rõ giữa UI state, async state và business state.

## Đọc khi nào
- Task chạm state holder, state, page/screen/view hoặc widget interaction.
- Bug liên quan loading, retry, empty, pagination, debounce, refresh.
- Cần thêm state mới, derive button enable state, hoặc tách state giữa màn và widget.

## Rule universal
- Detect state architecture trước bằng `flutter_architecture_adaptation`.
- Không đổi state management library chỉ để sửa task nhỏ.
- Không tạo duplicate source of truth dù project dùng Bloc, Riverpod, Provider, GetX, MVVM hay local state.
- Follow feature gần nhất nếu project đang mix nhiều pattern.

## Base pattern
- `BasePage` tự gọi `cubit.initData()`.
- `BasePage` tự:
  - gọi `onViewLoaded()` khi `loading -> loaded`
  - show error message từ `errorEntity`
  - show/hide overlay theo `processing`
  - render error page khi `pageStatus == error`
- `BaseCubit.launch()` là flow async chuẩn cho page-level loading/error.

Pattern trên chỉ là ví dụ của repo này. Ở project khác, map tương đương:
- Bloc/Cubit: event/method -> state -> BlocBuilder/Selector.
- Riverpod: provider/notifier -> AsyncValue/state -> Consumer/select.
- Provider/ChangeNotifier: notifier/service -> notifyListeners/selectors.
- GetX: controller -> observable/update -> Obx/GetBuilder.
- MVVM: ViewModel -> view state/effects -> view binding.
- StatefulWidget: local state chỉ cho UI-local behavior nhỏ.

## Nuance trong repo này
- Có state default `PageStatus.initial`, có state default `PageStatus.loaded`.
- Feature list thường thêm cờ riêng như `listProcessing`, `loadingMore`, `enableLoadMore`.
- Refresh chéo màn hình thường dùng `GlobalEvent` + `EventRefreshType`.
- Search thường có debounce timer trong cubit.
- Page có thể gọi `setupListeners()` trong `initState()` sau `super.initState()`.
- `BasePage` luôn gọi `cubit.initData()` trong `initState()`.
- `BaseCubit.launch()` tự phân biệt page-level loading với overlay processing.
- Một số page lớn tối ưu rebuild bằng `BlocSelector` + record type thay vì `BlocBuilder` cho toàn cây widget.

## State management rule
### Phân loại state rõ
- `page state`: loading/error/loaded của cả page.
- `section state`: list loading, load-more, picker state, expansion, tab state.
- `derived state`: enable/disable CTA, visibility, validation summary.
- `ephemeral UI event`: open picker, snackbar, route action; không lưu dư thừa nếu không cần.

### Nơi đặt state
- Business / async orchestration: ở state holder chính của project.
- Derived state: ưu tiên derive từ fields có sẵn trong `State`, không tạo thêm cờ duplicate nếu có thể tính được.
- Pure widget-local state: chỉ giữ cục bộ nếu không ảnh hưởng flow business hoặc cross-widget sync.

### Tránh duplicate source of truth
- Không giữ đồng thời `selectedItems` và `hasSelection` nếu `hasSelection` tính được từ list.
- Không giữ `isButtonEnabled` nếu có thể derive từ form values/state hiện có.
- Không giữ raw response trong state khi chỉ cần entity hoặc view model tối thiểu.
- Nếu ban đầu màn dùng mock data với các field rời như `name`, `address`, `phone`, nhưng khi nối API đã có model tổng hợp như `User(name, address, phone)`, phải xoá các field rời trùng nghĩa khỏi state và dùng trực tiếp `User` làm source of truth.
- Chỉ giữ field rời ngoài model khi đó là UI-only state hoặc derived value không thuộc model backend, và cần ghi rõ lý do giữ lại.

### Emit state
- Mỗi lần emit phải có lý do rõ:
  - đổi page status
  - đổi list state
  - đổi derived state quan trọng
- Tránh emit nhiều lần liên tiếp nếu có thể gộp thành một state nhất quán hơn.

## Khi viết cubit mới hoặc sửa cubit cũ
- Với Cubit/Bloc, dùng async helper hiện có nếu project có.
- Với Riverpod/Provider/GetX/MVVM, dùng lifecycle cleanup tương ứng: `dispose`, `ref.onDispose`, controller close, subscription cancel.
- Nếu feature có paging, đừng lạm dụng `processing` overlay cho load-more; follow pattern cờ riêng của feature gần nhất.
- Nếu state cần seed từ route arg, dùng pattern project: constructor arg, provider family, route extra, binding hoặc configure method.
- Nếu action có optimistic UI hoặc async validation, tách rõ `processing` page-level với state của action đó.
- Nếu widget cần nhiều field lặp lại, cân nhắc derive view-facing field trước khi truyền xuống widget.
- Nếu page seed state từ route arg hoặc data edit mode, ưu tiên `configure(...)` trước `initData()` thay vì emit bổ sung muộn trong `builder`.
- Nếu flow cần cache local + remote refresh, phát hiện rõ source of truth đang là:
  - local cache trước
  - remote fetch sau
  - hay aggregated model trong state

## Derived state guideline
- Ưu tiên getter trong `State` cho:
  - CTA active
  - step completeness
  - section visibility
  - validation summary
- Chỉ persist field thật sự cần serialize/copy/compare.

## Widget và state management
- Widget reusable không tự giữ business state nếu Cubit đã là source of truth.
- Widget chỉ nhận:
  - view data
  - callback
  - visual flags cần thiết
- Nếu một widget con cần state riêng ngắn hạn, đảm bảo state đó không mâu thuẫn với Cubit state.
- Với read-only picker field ở mode disable, ưu tiên dùng `enabled: false` thay vì giữ field active rồi chặn `onTap`; cách này tránh focus/context-menu side effects trên iOS.
- Với section lớn nhiều subsection, có thể truyền record/view data đã derive sẵn vào widget con để giảm props và giảm coupling với toàn bộ state.

## Khi review
- `pageStatus` transition có hợp lý không.
- `processing` có vô tình bật overlay ở load-more/search debounce không.
- Subscription/timer có được hủy không.
- Event refresh có gây duplicate call không.
- Có duplicate source of truth không.
- Có giữ song song model tổng hợp và các field rời cùng nghĩa trong state không.
- Derived state đang được tính đúng chỗ chưa.
- State mới có làm tăng blast radius không cần thiết không.
- Có đang emit liên tiếp chỉ để clear/set các cờ có thể gộp cùng một lần không.
- Có đang rebuild cả page trong khi chỉ một section đổi không.
