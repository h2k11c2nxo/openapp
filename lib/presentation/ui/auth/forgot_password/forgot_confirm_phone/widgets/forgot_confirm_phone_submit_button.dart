import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class ForgotConfirmPhoneSubmitButton extends StatelessWidget {
  final bool activeButton;
  final VoidCallback onTap;
  const ForgotConfirmPhoneSubmitButton({
    super.key,
    required this.activeButton, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        title: LocaleKeys.next.tr(),
        appButtonSize: AppButtonSize.medium(),
        appButtonColor: AppButtonColor.primary(),
        onPress: activeButton
            ? () {
               onTap.call();
              }
            : null,
      ),
    );
  }
}
