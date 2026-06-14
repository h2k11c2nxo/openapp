import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/tap_detector/single_tap_detector.dart';

class ProfileSectionItemWidget extends StatelessWidget {
  const ProfileSectionItemWidget({super.key, required this.iconUrl, required this.title, required this.onTapAction});
  final String iconUrl;
  final String title;
  final VoidCallback onTapAction;

  @override
  Widget build(BuildContext context) {
    return SingleTapDetector(
      onTap: () {
        onTapAction.call();
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              AppImage(iconUrl, width: 24, height: 24),
              Gap(12),
              Text(title, style: AppTextStyle.textBodyB5),
            ],
          ),
          Gap(12),
          AppImage(Assets.icons.icArrowRight, width: 12, height: 12),
        ],
      ),
    );
  }
}
