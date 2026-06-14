import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key, this.avatarUrl});
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(LocaleKeys.account.tr(), style: AppTextStyle.textHeadingH0),
        Gap(20),
        _buildProfile(),
      ],
    );
  }

  Widget _buildProfile() {
    return Row(
      children: [
        AppImage(avatarUrl ?? '', width: 72, height: 72, borderRadius: BorderRadius.circular(9999)),
        Gap(16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(LocaleKeys.hi.tr(), style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textSecondary)),
            Gap(2),
            Text('Nguyễn Thành Trung', style: AppTextStyle.textSubtitleS4),
          ],
        ),
      ],
    );
  }
}
