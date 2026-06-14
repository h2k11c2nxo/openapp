import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class LoginForGotPasswordWidget extends StatelessWidget {
  const LoginForGotPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: AppButton.text(
        title: LocaleKeys.forgot_password.tr(),
        appButtonSize: AppButtonSize.xs(),
        onPress: () {
          context.pushRoute(const ForgotConfirmPhoneRoute());
        },
        appButtonColor: AppButtonColor.custom(backgroundColor: BaseColor.transparent, contentColor: PrimaryColor.s600),
      ),
    );
  }
}
