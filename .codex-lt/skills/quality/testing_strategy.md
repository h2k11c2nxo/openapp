# Testing Strategy

## Mục tiêu
Viết test thực dụng cho Flutter project theo test harness hiện có, tập trung vào logic đáng giá nhất thay vì dựng bộ test hình thức.

## Detect test context trước
- Kiểm tra `test/`, `integration_test/`, package test, CI scripts và dependency trong `pubspec.yaml`.
- Xác định stack: `flutter_test`, `bloc_test`, Riverpod provider test, Mockito/mocktail, Patrol, integration test, golden test.
- Nếu chưa có test infra, ưu tiên manual verify hoặc test logic thuần trước khi thêm dependency.

## Ưu tiên test theo thứ tự
1. Usecase đơn giản nhưng quan trọng.
2. Mapper/model conversion dùng `EntityConvertible`.
3. State holder transition cho flow có branching: Cubit/Bloc/Notifier/ViewModel/Controller/ChangeNotifier.
4. Widget state quan trọng, ít phụ thuộc layout.

## Nên tránh trước
- Golden test hoặc widget test nặng nếu chưa có harness ổn định.
- Mock sâu mọi dependency khi có thể dùng fake/manual stub.
- Test chi tiết generated behavior của freezed/json_serializable.

## Tổ chức đề xuất
- Mirror cấu trúc `lib/` trong `test/`.
- Mỗi file test nên cover success, error, empty hoặc retry nếu flow có.
- Với list/paging state holder, test riêng refresh và loadMore.

## Khi cần thêm dependency test
- Chỉ thêm mock library khi manual fake không còn hợp lý.
- Nếu thêm dependency mới, ghi rõ lý do trong context/history hoặc PR summary.
