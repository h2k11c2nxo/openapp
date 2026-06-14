# Edit Profile Business Phone Overflow Fix

- Time: 2026-05-05 08:45:43 +0700
- Trigger: User reported that the phone number in the `edit_profile` activity/business tab was overflowing outside the business card.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-05-05-edit-profile-business-phone-overflow-fix.md`
  - `lib/presentation/ui/profile/widgets/profile_business_card_view.dart`
- Summary:
  - Added `maxLines: 1` and `TextOverflow.ellipsis` to the shared phone text in `ProfileBusinessCardView`.
- Reason:
  - The shared business card constrained the address text but left the phone text unconstrained, so long or combined phone values could overflow the card width.
- Expected effect:
  - Phone text in the `edit_profile` business tab no longer overflows outside the card and will truncate safely with ellipsis.
  - `my_profile` business cards inherit the same safer behavior because they use the same shared card view.
- Verification:
  - `dart format lib/presentation/ui/profile/widgets/profile_business_card_view.dart` completed successfully.
  - `fvm flutter analyze lib/presentation/ui/profile/widgets/profile_business_card_view.dart lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_card_widget.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_shop_item_widget.dart` passed with no issues.
