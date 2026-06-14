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
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

Future<void> showDeleteSuccessAccountDialog(BuildContext context, {required VoidCallback onTapButton}) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) => PersonalProfilePopupSuccessDeleteAccountWidget(onTapButton: onTapButton),
  );
}

class PersonalProfilePopupSuccessDeleteAccountWidget extends StatelessWidget {
  const PersonalProfilePopupSuccessDeleteAccountWidget({super.key, required this.onTapButton});

  final VoidCallback onTapButton;

  @override
  Widget build(BuildContext context) {
    return AppAlertDialogCustom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      actions: [
        SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              AppImage(Assets.icons.icLock, width: 30, height: 30),
              Gap(16),
              Text(LocaleKeys.disable_account.tr(), style: AppTextStyle.textHeadingH3),
              Gap(8),
              Text(
                LocaleKeys.account_disable_success.tr(),
                style: AppTextStyle.textCaptionC5,
                textAlign: TextAlign.center,
              ),
              Gap(24),
              Row(
                children: [
                  Expanded(
                    child: AppButton.text(
                      title: LocaleKeys.confirm.tr(),
                      appButtonSize: AppButtonSize.medium(),
                      onPress: () {
                        onTapButton.call();
                        Navigator.pop(context);
                      },
                      appButtonColor: AppButtonColor.custom(
                        backgroundColor: PrimaryColor.s600,
                        contentColor: BaseColor.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
