import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

enum DialogType { info, success, error }

class AppDialog {
  final BuildContext context;
  final DialogType type;
  final String? title;
  final String? description;
  final String? okText;
  final VoidCallback? onOkPressed;
  final String? cancelText;
  final VoidCallback? onCancelPressed;
  final bool? dismissible;
  final VoidCallback? onDismissed;
  final String? icon;
  final String? imageBackground;

  AppDialog({
    required this.context,
    this.type = DialogType.info,
    this.title,
    this.description,
    this.okText = '',
    this.onOkPressed,
    this.cancelText = '',
    this.onCancelPressed,
    this.onDismissed,
    this.dismissible = false,
    this.icon,
    this.imageBackground,
  });

  void show() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return _buildDialog;
      },
    );
  }

  Widget get _buildDialog {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        onTap: () {
          if (dismissible == true) {
            dismiss();
          }
        },
        child: Container(
          color: Colors.transparent,
          height: double.infinity,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                child: Column(
                  children: [
                    if (imageBackground != null && imageBackground!.isNotEmpty) ...[
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(16),
                          topLeft: Radius.circular(16),
                        ),
                        child: Assets.images.dialogPlaceholder.image(),
                      ),
                    ],
                    _buildBaseBody,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _buildBaseBody {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: (imageBackground != null && imageBackground!.isNotEmpty) ? 16 : 24,
      ),
      child: Column(children: [_buildIcon, _buildTitleText, _buildDescriptionText, _buildActions]),
    );
  }

  Widget get _buildIcon {
    return (icon != null && icon!.isNotEmpty)
        ? Column(children: [Image.asset(icon ?? Assets.images.tickCircle.path, width: 80, height: 80), const Gap(12)])
        : const SizedBox.shrink();
  }

  Widget get _buildTitleText {
    if ((title ?? '').isEmpty) return const SizedBox();
    return Container(
      margin: const EdgeInsets.only(top: 4),
      child: Text(title ?? '', textAlign: TextAlign.center, style: AppTextStyle.textHeadingH3),
    );
  }

  Widget get _buildDescriptionText {
    if ((description ?? '').isEmpty) return const SizedBox();
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Text(description ?? '', textAlign: TextAlign.center, style: AppTextStyle.textCaptionC5),
    );
  }

  Widget get _buildActions {
    final bool showOkButton = (okText ?? '').isNotEmpty;
    final bool showCancelButton = (cancelText ?? '').isNotEmpty;
    final List<Widget> buttons = [];
    if (showOkButton) {
      buttons.add(const Gap(32));
      buttons.add(_buildOkButton);
    }
    if (showCancelButton) {
      buttons.add(const Gap(8));
      buttons.add(_buildCancelButton);
    }
    return Column(children: buttons);
  }

  Widget get _buildOkButton {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        title: okText ?? '',
        appButtonSize: AppButtonSize.medium(),
        appButtonColor: AppButtonColor.primary(),
        onPress: () {
          dismiss();
          onOkPressed?.call();
        },
      ),
    );
  }

  Widget get _buildCancelButton {
    return SizedBox(
      width: double.infinity,
      child: AppButton.text(
        title: cancelText ?? '',
        appButtonSize: AppButtonSize.medium(),
        appButtonColor: AppButtonColor.custom(
          backgroundColor: AppColors.buttonBackgroundSecondary,
          contentColor: AppColors.textPrimary,
        ),
        onPress: () {
          dismiss();
          onCancelPressed?.call();
        },
      ),
    );
  }

  void dismiss() {
    Navigator.of(context).pop();
    onDismissed?.call();
  }
}
