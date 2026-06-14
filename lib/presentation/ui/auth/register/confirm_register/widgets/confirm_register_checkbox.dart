import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/check_box/app_checkbox.dart';

class ConfirmRegisterCheckbox extends StatelessWidget {
  final ValueChanged<bool> onChanged;
  final bool value;
  const ConfirmRegisterCheckbox({super.key, required this.onChanged, required this.value});

  @override
  Widget build(BuildContext context) {
    return AppCheckBox(
      crossAxisAlignment: CrossAxisAlignment.start,
      onChanged: (v) {
        onChanged(v);
      },
      value: value,
      titleWidget: RichText(
        text: TextSpan(
          text: LocaleKeys.i_accept_with.tr(),
          style: AppTextStyle.textCaptionC5,
          children: [
            TextSpan(
              text: LocaleKeys.terms_of_service.tr(),
              style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.buttonBackgroundPrimary),
            ),
            TextSpan(text: LocaleKeys.application.tr(), style: AppTextStyle.textCaptionC5),
          ],
        ),
      ),
    );
  }
}
