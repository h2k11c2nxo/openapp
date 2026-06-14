import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class ConfirmPhoneSubmitButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback onTap;
  const ConfirmPhoneSubmitButton({super.key, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        title: LocaleKeys.next.tr(),
        appButtonSize: AppButtonSize.medium(),
        appButtonColor: AppButtonColor.primary(),
        onPress: isActive
            ? () {
                onTap.call();
              }
            : null,
      ),
    );
  }
}
