# Agent Defect Memory

## Mục tiêu
Lưu các lỗi hoặc regression do agent tạo ra để lần sửa sau không chỉ fix code mà còn giữ lại prevention rule, missed signal và verify cần bổ sung.

## Khi nào cập nhật
- Khi user nói rõ lỗi này do lần sửa trước của agent tạo ra.
- Khi fix một regression phát sinh từ thay đổi gần nhất của agent.
- Khi review hoặc verify chỉ ra một failure mode đáng lẽ agent phải chặn từ trước.

## Cách dùng
- Không để case `agent-caused defect` kết thúc bằng `no-op`.
- Nếu pattern đã tồn tại, cập nhật `Last seen`, `Hit count`, `System updates` thay vì tạo item trùng.
- Nếu prevention đã rõ, promote sang `lessons_learned.md` hoặc patch trực tiếp agent/skill/workflow tương ứng.

## Entry template
### DEFECT-XXXX: short title
- Status: active / mitigated
- First seen:
- Last seen:
- Hit count:
- Trigger:
- Symptom:
- Root cause:
- Missed signal:
- Wrong assumption:
- Prevention rule:
- Verify to add:
- System updates:

## Active Patterns
- Chưa có item mở.

## Mitigated Patterns
### DEFECT-0002: Existing business editor dropped taxonomy identity on local return
- Status: mitigated
- First seen: 2026-05-06
- Last seen: 2026-05-06
- Hit count: 1
- Trigger: Agent changed `edit_profile` business flow to use `TagEnrichmentEntity` and `userActivityTagId`, but kept the editor opening existing businesses with `tagId` only and no seeded business snapshot.
- Symptom: In `edit_profile`, opening an existing business, editing it, returning to the parent screen, then pressing parent `Lưu thay đổi` did not update enrichment on backend.
- Root cause: The business editor state for existing items did not preserve `activityCode/taxonomyCode` when configured only by `tagId`. `buildResult()` returned a business without taxonomy identity, and `activityTagsFromActivitiesAndBusinesses()` dropped that business from the final `updateProfileFull` payload because it groups by `taxonomyCode`.
- Missed signal: Static analyzer passed because the failure was a runtime state-shape issue. The verify path did not cover the full parent-child save flow after returning from the editor.
- Wrong assumption: If the editor had `tagId`, it could reconstruct all required save fields later without explicitly seeding the current business snapshot.
- Prevention rule: For nested edit flows that return a local entity to a parent save screen, always preserve the parent save identity fields on the returned object, especially grouping/filter keys like `taxonomyCode`. If a child editor can be opened by identifier only, add a verify path that confirms the returned object still participates in the parent aggregate save payload.
- Verify to add: Manual verify `edit_profile -> open existing business -> change brandName -> save child editor -> save parent edit_profile -> reload from API and confirm the business enrichment changed`.
- System updates: Seed existing business objects directly into `EditProfileBusinessEditorRoute` from `edit_profile_page.dart` and hydrate `activityField/activityCode` from `ProfileTag` in `edit_profile_business_editor_cubit.dart`.

### DEFECT-0001: Focus-gated textfield sync broke picker value refresh
- Status: mitigated
- First seen: 2026-04-16
- Last seen: 2026-04-17
- Hit count: 4
- Trigger: Agent changed `AppTextFieldCustomWidget` to avoid syncing `initialValue` into the controller while the field had focus, to prevent cursor movement from rewriting text.
- Symptom: Text fields inside edit profile bottom sheets did not show the newly selected picker value after selection; after the sync fix, read-only picker text could remain highlighted/selected; after disabling input suggestions globally, editable fields could not input Vietnamese properly; after restoring all IME features, editable fields could auto-insert spaces when moving the caret.
- Root cause: The fix treated all focused text fields the same. Picker/read-only fields can remain focused after opening and closing a bottom sheet, but still need to sync external `initialValue` changes immediately and should not allow text selection/cursor behavior. A later mitigation disabled `autocorrect/enableSuggestions/smartDashes/smartQuotes` globally, which overreached and interfered with IME composition for Vietnamese text input. Restoring `autocorrect` globally reintroduced keyboard suggestion commits while moving the caret.
- Missed signal: The verify path only covered editable cursor behavior and analyzer, not read-only picker fields or Vietnamese IME composition.
- Wrong assumption: "Focused" meant "currently user-editing text"; for picker/read-only fields, focus can be active even though the user is selecting from a bottom sheet.
- Prevention rule: When changing shared textfield controller/focus behavior, distinguish editable fields from picker/read-only/disabled fields. Editable fields should avoid external sync while focused; picker/read-only fields should still sync selected values and should disable cursor/interactive selection unless there is a clear copy/edit requirement. Do not disable `enableSuggestions` globally because Vietnamese and other IMEs rely on composition behavior; prefer `autocorrect: false` plus `enableSuggestions: true` when preventing automatic suggestion commits or spaces while moving the caret.
- Verify to add: Manually test at least one editable text field and one read-only picker field after textfield changes: move caret without text mutation or auto-space, type Vietnamese with IME composition, select a new bottom-sheet value and confirm the field displays it, then confirm the picker text is not highlighted.
- System updates: App fix applied in `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`; updated the entry after separating picker/read-only tap handling from editable text input and using IME-friendly editable defaults that keep suggestions enabled while disabling autocorrect-driven commits.
