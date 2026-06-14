import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class OtpSubmitButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isActive;
  const OtpSubmitButton({super.key, required this.onPressed, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        title: LocaleKeys.confirm.tr(),
        appButtonSize: AppButtonSize.medium(),
        appButtonColor: AppButtonColor.primary(),
        onPress: isActive
            ? () {
                onPressed.call();
              }
            : null,
      ),
    );
  }
}
