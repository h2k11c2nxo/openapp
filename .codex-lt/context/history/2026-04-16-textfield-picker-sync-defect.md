# Textfield Picker Sync Defect

- Time: 2026-04-16 17:10:53 +07
- Trigger: User reported that text fields in bottom sheets did not show the newly selected value after the previous shared textfield cursor fix.
- Change type: defect-memory update
- Files touched:
  - `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`
  - `.codex/context/shared/agent_defect_memory.md`
  - `.codex/context/history/2026-04-16-textfield-picker-sync-defect.md`
- Summary:
  - Adjusted shared textfield initial-value sync so editable focused fields are protected from controller rewrites, while read-only/picker/disabled fields still sync external selected values.
  - Added `DEFECT-0001` to defect memory with root cause, prevention rule, and verify path.
- Reason: The previous fix overgeneralized focus handling and missed read-only picker fields that remain focused while their display value is state-driven.
- Expected effect: Future textfield changes should verify both editable cursor behavior and picker/read-only display refresh before closeout.

## Follow-up 17:19 +07
- Trigger: User showed read-only picker text highlighted after selecting a value.
- Change type: app fix / defect-memory update
- Files touched:
  - `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`
  - `.codex/context/shared/agent_defect_memory.md`
- Summary:
  - Disabled cursor and interactive text selection for read-only text fields so picker fields do not show blue selected text after value changes.
  - Updated `DEFECT-0001` prevention and verify path to include read-only picker selection state.
- Verify: `fvm flutter analyze lib/presentation/widgets/text_field/app_text_field_custom_widget.dart lib/presentation/ui/profile/edit_profile`
