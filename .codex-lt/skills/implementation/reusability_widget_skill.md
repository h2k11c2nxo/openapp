# Reusability Widget Skill

## Mục tiêu
Giúp coder tách và thiết kế widget tái sử dụng đúng mức: giảm lặp UI, giữ API widget rõ ràng, nhưng không over-abstract hoặc tạo component chung vô nghĩa.

## Đọc khi nào
- Task chạm nhiều UI block giống nhau hoặc gần giống nhau.
- Cần tách màn hình lớn thành widget con để dễ đọc, dễ test, dễ maintain.
- Cần sửa widget dùng lại ở nhiều màn nhưng không muốn làm hỏng flow khác.
- Task Figma dẫn tới nhiều section/component lặp.

## Khi nào nên tách widget
- Cùng một UI block lặp lại từ 2 nơi trở lên với behavior gần giống.
- Một widget/page đang quá dài và có section có thể đặt tên rõ ràng.
- Có thể định nghĩa input/output của widget bằng props rõ ràng.
- Tách ra giúp cô lập scope style/state/event tốt hơn.

## Khi nào không nên tách
- Chỉ dùng đúng 1 nơi và chưa có dấu hiệu tái sử dụng.
- Tách ra nhưng props quá nhiều, khó hiểu hơn code inline.
- Phần khác nhau giữa các nơi dùng lớn hơn phần giống nhau.
- Tách ra chỉ để “đẹp cấu trúc” mà không tăng readability hay reuse thật.

## Rule thiết kế widget reuse
1. Tách theo responsibility, không tách theo “độ dài file” đơn thuần.
2. Ưu tiên widget `stateless` nếu không cần giữ state cục bộ.
3. State màn hình vẫn nằm ở `Cubit/State`; widget chỉ nhận state đã map sẵn hoặc callback cần thiết.
4. Props phải nói được intent:
   - dữ liệu vào
   - event callback
   - visual config thật sự cần
5. Không truyền raw model quá sâu nếu chỉ cần vài field hiển thị.
6. Không nhét business logic vào widget reusable.

## API widget tốt
- Tên widget phản ánh vai trò UI, không phản ánh vị trí tạm thời trong tree.
- Props ít nhưng đủ nghĩa.
- Callback đặt theo intent: `onTapAddArea`, `onSelectTime`, `onRetry`.
- Nếu có variant rõ, cân nhắc enum/bool ngắn gọn; tránh nhiều bool chồng chéo.

## File placement
- Widget chỉ dùng trong 1 feature:
  - đặt trong `presentation/ui/<feature>/widgets/`
- Widget dùng lại trong một sub-domain:
  - đặt gần sub-domain đó, không đẩy vội vào global shared
- Chỉ đưa vào `presentation/widgets/` khi đã là shared pattern thật giữa nhiều feature.

## Guardrails cho Flutter project
- Không nâng widget lên shared/global quá sớm.
- Không để widget reusable phụ thuộc thẳng vào datasource/usecase.
- Không phá localization flow khi extract widget.
- Không làm API widget generic quá mức kiểu `dynamic data`, `Function onAction`.
- Nếu widget đang được nhiều màn dùng, phải review blast radius trước khi đổi API.

## Repo tuning: DriverPlus
- Ưu tiên placement theo scope thật:
  - chỉ dùng trong một flow: `presentation/ui/<feature>/widgets/`
  - shared thật giữa nhiều feature: `presentation/widgets/`
- Với repo này, extract tốt thường đi theo một trong hai kiểu:
  - section widget thuần nhận view data + callback
  - feature widget có `BlocSelector` ở page cha, rồi truyền record/view model đã derive xuống widget con
- Đừng truyền nguyên `State` hoặc nguyên entity/domain model xuống nhiều tầng nếu widget chỉ cần vài field.
- Với page lớn kiểu edit profile business, ưu tiên tách theo section nghiệp vụ:
  - tab/step shell
  - general step
  - operating step
  - amenities step
  - bottom bar
- Nếu widget reuse có text người dùng thấy, giữ `.tr()` ở ranh giới phù hợp và không để extract làm rơi localization coverage.
- Nếu extract từ shared text field/picker flow, kiểm tra lại read-only/focus/IME behavior vì repo đã có defect memory ở vùng này.

## Checklist trước khi extract
- Widget này đã đủ ổn định chưa.
- Có bao nhiêu nơi dùng hiện tại.
- Shared phần nào, khác phần nào.
- Props có thể đặt tên rõ ràng không.
- Có cần giữ backward-compatible API tạm thời không.

## Verify tối thiểu
- Màn hiện tại không bị đổi behavior ngoài scope.
- Widget cũ và mới render giống nhau ở state chính.
- Callback vẫn đi đúng flow cũ.
- Những màn khác đang dùng widget đó không bị vỡ layout hoặc interaction.
