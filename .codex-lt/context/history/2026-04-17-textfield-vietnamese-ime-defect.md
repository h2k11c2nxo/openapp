# Textfield Vietnamese IME Defect

- Time: 2026-04-17 09:14:21 +07
- Trigger: User reported Vietnamese input no longer worked in text fields after previous shared textfield fixes.
- Change type: app fix / defect-memory update
- Files touched:
  - `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`
  - `.codex/context/shared/agent_defect_memory.md`
  - `.codex/context/history/2026-04-17-textfield-vietnamese-ime-defect.md`
- Summary:
  - Restored editable textfield defaults for `autocorrect`, `enableSuggestions`, `smartDashesType`, and `smartQuotesType`.
  - Kept read-only picker fixes for cursor and interactive selection.
  - Updated `DEFECT-0001` to include IME composition as a required verification path.
- Reason: The previous mitigation for cursor/auto-space behavior disabled text input features globally and interfered with Vietnamese IME composition.
- Verify: `fvm flutter analyze lib/presentation/widgets/text_field/app_text_field_custom_widget.dart lib/presentation/ui/profile/edit_profile`
- Expected effect: Editable fields should allow Vietnamese input again while picker/read-only fields keep correct display and selection behavior.

## Follow-up
- Trigger: User asked whether there is a more effective fix.
- Change type: app fix refinement / defect-memory update
- Files touched:
  - `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`
  - `.codex/context/shared/agent_defect_memory.md`
- Summary:
  - Refactored `AppTextFieldCustomWidget` to distinguish editable text fields from picker/read-only fields.
  - Picker fields now handle tap via an outer wrapper and ignore pointer events inside `TextFormField`, preventing focus/selection without disabling IME behavior globally.
  - Editable fields keep normal IME/autocorrect/suggestion behavior and only avoid external controller sync while focused.
- Verify: `fvm flutter analyze lib/presentation/widgets/text_field/app_text_field_custom_widget.dart lib/presentation/ui/profile/edit_profile`

## Follow-up 2
- Trigger: User reported editable fields still auto-insert spaces when moving the cursor, while Vietnamese input must keep working.
- Change type: app fix refinement / defect-memory update
- Files touched:
  - `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`
  - `.codex/context/shared/agent_defect_memory.md`
- Summary:
  - Changed shared editable textfield defaults to `autocorrect: false` while keeping `enableSuggestions: true`.
  - Disabled smart dash/quote substitutions to avoid implicit text mutation unrelated to IME composition.
  - Kept picker/read-only wrapper behavior unchanged.
- Verify: `fvm flutter analyze lib/presentation/widgets/text_field/app_text_field_custom_widget.dart lib/presentation/ui/profile/edit_profile`
