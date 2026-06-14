import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class AppHotlineWidget extends StatelessWidget {
  const AppHotlineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(' Liên hệ tổng đài CSKH', style: AppTextStyle.textCaptionC7),
        Gap(4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppImage(Assets.icons.icPhoneCalling, width: 16, height: 16),
            Gap(4),
            Text('0985 135 050', style: AppTextStyle.textSubtitleS5.copyWith(color: PrimaryColor.s600)),
          ],
        ).paddingOnly(bottom: 36),
      ],
    );
  }
}
