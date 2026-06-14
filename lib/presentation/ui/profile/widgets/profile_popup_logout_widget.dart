import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/notify/app_alert_dialog_custom.dart';

Future<void> showLogoutDialog(BuildContext context, {required VoidCallback onTapButton}) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) => ProfilePopupLogoutWidget(onTapButton: onTapButton),
  );
}

class ProfilePopupLogoutWidget extends StatelessWidget {
  const ProfilePopupLogoutWidget({super.key, required this.onTapButton});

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
              Text(LocaleKeys.logout.tr(), style: AppTextStyle.textHeadingH3),
              Gap(8),
              Text(LocaleKeys.are_you_sure_logout.tr(), style: AppTextStyle.textCaptionC5),
              Gap(16),
              Row(
                children: [
                  Expanded(
                    child: AppButton.text(
                      title: LocaleKeys.back.tr(),
                      appButtonSize: AppButtonSize.medium(),
                      onPress: () {
                        Navigator.pop(context);
                      },
                      appButtonColor: AppButtonColor.custom(
                        backgroundColor: AppColors.bgSecondary,
                        contentColor: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Gap(8),
                  Expanded(
                    child: AppButton.text(
                      title: LocaleKeys.sure.tr(),
                      appButtonSize: AppButtonSize.medium(),
                      onPress: () {
                        onTapButton.call();
                        Navigator.pop(context);
                      },
                      appButtonColor: AppButtonColor.custom(
                        backgroundColor: AppColors.textError,
                        contentColor: AppColors.textWhite,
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
