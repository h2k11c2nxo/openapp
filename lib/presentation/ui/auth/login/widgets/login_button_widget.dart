import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class LoginButtonWidget extends StatelessWidget {
  const LoginButtonWidget({super.key, this.isActive = false, required this.onTap});
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppButton.text(
      title: LocaleKeys.login.tr(),
      appButtonSize: AppButtonSize.medium(),
      onPress: isActive
          ? () {
              onTap.call();
            }
          : null,
      appButtonColor: AppButtonColor.custom(backgroundColor: PrimaryColor.s600, contentColor: BaseColor.white),
    );
  }
}
