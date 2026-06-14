import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/notify/app_alert_dialog_custom.dart';

void showRegisterFailDialog(BuildContext context, VoidCallback onRetry) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return RegisterFailDialog(onRetry: onRetry);
    },
  );
}

class RegisterFailDialog extends StatelessWidget {
  final VoidCallback onRetry;

  const RegisterFailDialog({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return AppAlertDialogCustom(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppImage(Assets.icons.icCloseCircle, width: 52, height: 52),
          const Gap(16),
          Text(LocaleKeys.register_failed.tr(), textAlign: TextAlign.center, style: AppTextStyle.textHeadingH3),
          const Gap(8),
          Text(LocaleKeys.please_login_again.tr(), textAlign: TextAlign.center, style: AppTextStyle.textCaptionC5),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: AppButton.text(
                title: LocaleKeys.login.tr(),
                appButtonSize: AppButtonSize.medium(),
                appButtonColor: AppButtonColor.primary(),
                onPress:onRetry
            ),
          ),
        ],
      ),
    );
  }
}
