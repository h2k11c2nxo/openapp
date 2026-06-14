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

Future<void> showDeleteAccountDialog(
  BuildContext context, {
  required VoidCallback onTapButton,
  required TextEditingController textController,
}) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) =>
        PersonalProfilePopupDeleteAccountWidget(onTapButton: onTapButton, textEditingController: textController),
  );
}

class PersonalProfilePopupDeleteAccountWidget extends StatelessWidget {
  const PersonalProfilePopupDeleteAccountWidget({
    super.key,
    required this.onTapButton,
    required this.textEditingController,
  });

  final VoidCallback onTapButton;
  final TextEditingController textEditingController;

  @override
  Widget build(BuildContext context) {
    return AppAlertDialogCustom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      actions: [
        SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              AppImage(Assets.icons.icTrash, width: 30, height: 30),
              Gap(16),
              Text(LocaleKeys.delete_account.tr(), style: AppTextStyle.textHeadingH3),
              Gap(8),
              Text(
                LocaleKeys.are_you_sure_delete_account.tr(),
                style: AppTextStyle.textCaptionC5,
                textAlign: TextAlign.center,
              ),
              Gap(16),
              AppTextFieldCustomWidget(
                controller: textEditingController,
                textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
                label: LocaleKeys.password.tr(),
                isRequired: true,
                obscureText: true,
              ),
              Gap(24),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: textEditingController,
                builder: (_, value, __) {
                  final isActive = value.text.isNotEmpty;
                  return Row(
                    children: [
                      Expanded(
                        child: AppButton.text(
                          title: LocaleKeys.cancel.tr(),
                          appButtonSize: AppButtonSize.medium(),
                          onPress: () {
                            Navigator.pop(context);
                            textEditingController.clear();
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
                          title: LocaleKeys.confirm.tr(),
                          appButtonSize: AppButtonSize.medium(),
                          onPress: isActive
                              ? () {
                                  onTapButton.call();
                                  Navigator.pop(context);
                                  textEditingController.clear();
                                }
                              : null,
                          appButtonColor: AppButtonColor.custom(
                            backgroundColor: AppColors.textError,
                            contentColor: AppColors.textWhite,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
