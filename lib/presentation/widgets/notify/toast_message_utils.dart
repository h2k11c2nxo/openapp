import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_shadows.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/enums/app_message_type.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:toastification/toastification.dart';

class ToastMessageUtils {
  ToastMessageUtils._();

  static void showOnMessageGlobal(AppMessageType appMessageType, String? title, String? content) {
    toastification.showCustom(
      builder: (context, holder) => Container(
        width: double.infinity,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.bgBase,
          borderRadius: BorderRadius.circular(8),
          boxShadow: AppShadow.boxShadow,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(color: getBgColor(appMessageType), borderRadius: BorderRadius.circular(100)),
              child: AppImage(getIcon(appMessageType), width: 16, height: 16),
            ),
            Gap(8),
            Expanded(
              child: Column(
                spacing: 4,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title != null
                      ? Text(title, style: AppTextStyle.textSubtitleS5.copyWith(color: getTextColor(appMessageType)))
                      : SizedBox.shrink(),
                  content != null
                      ? Text(
                          content,
                          style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textTertiary),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                          textAlign: TextAlign.start,
                        )
                      : SizedBox.shrink(),
                ],
              ),
            ),
          ],
        ),
      ).paddingAll(12),
      // context: appRouter.navigatorKey.currentContext,
      autoCloseDuration: const Duration(seconds: 3),
      alignment: Alignment.topCenter,
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(opacity: animation, alwaysIncludeSemantics: true, child: child);
      },
    );
  }

  static ToastificationType toastMessageType(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return ToastificationType.success;
      case AppMessageType.error:
        return ToastificationType.error;
      case AppMessageType.warning:
        return ToastificationType.warning;
      case AppMessageType.errorCustom:
        return ToastificationType.error;
    }
  }

  static Color getBgColor(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return AppColors.bgSuccess;
      case AppMessageType.error:
      case AppMessageType.warning:
        return AppColors.bgError;
      case AppMessageType.errorCustom:
        return AppColors.bgError;
    }
  }

  static Color getTextColor(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return AppColors.textSuccess;
      case AppMessageType.error:
      case AppMessageType.warning:
        return AppColors.textError;
      case AppMessageType.errorCustom:
        return AppColors.textError;
    }
  }

  static String getIcon(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return 'Assets.icons.icVerify';
      case AppMessageType.error:
      case AppMessageType.warning:
      case AppMessageType.errorCustom:
        return Assets.icons.icError.path;
    }
  }
}
