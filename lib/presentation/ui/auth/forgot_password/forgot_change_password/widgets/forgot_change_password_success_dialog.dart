import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/notify/app_alert_dialog_custom.dart';

void showForgotChangePasswordSuccessDialog(BuildContext context, VoidCallback onLogin) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return ForgotChangePasswordSuccessDialog(onLogin: onLogin);
    },
  );
}

class ForgotChangePasswordSuccessDialog extends StatelessWidget {
  final VoidCallback onLogin;

  const ForgotChangePasswordSuccessDialog({super.key, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return AppAlertDialogCustom(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppImage(Assets.icons.icTickCircle.path, width: 52, height: 52, color: GreenColor.s500),
          const Gap(16),
          Text(LocaleKeys.change_password_success_title.tr(), textAlign: TextAlign.center, style: AppTextStyle.textHeadingH3),
          const Gap(8),
          Text(
            LocaleKeys.change_password_success_des.tr(),
            textAlign: TextAlign.center,
            style: AppTextStyle.textCaptionC5,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: AppButton.text(
              title: LocaleKeys.login.tr(),
              appButtonSize: AppButtonSize.medium(),
              appButtonColor: AppButtonColor.primary(),
              onPress: () {
                onLogin();
              },
            ),
          ),
        ],
      ),
    );
  }
}
