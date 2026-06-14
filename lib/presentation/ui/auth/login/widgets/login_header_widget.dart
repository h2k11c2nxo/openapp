import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(LocaleKeys.welcome_to_app.tr(), style: AppTextStyle.textHeadingH0),
        Gap(12),
        Text(LocaleKeys.use_account_dp.tr(), style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textTertiary)),
      ],
    );
  }
}
