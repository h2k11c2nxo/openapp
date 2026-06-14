import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class ConfirmRegisterButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isActive;
  const ConfirmRegisterButton({super.key, required this.onPressed, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        title: LocaleKeys.confirm.tr(),
        appButtonSize: AppButtonSize.medium(),
        onPress: isActive
            ? () {
                onPressed.call();
              }
            : null,
        appButtonColor: AppButtonColor.primary(),
      ),
    );
  }
}
