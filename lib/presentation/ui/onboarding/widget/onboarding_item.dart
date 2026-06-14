import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/presentation/ui/onboarding/model/onboarding_data.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class OnboardingItem extends StatelessWidget {
  final OnboardingData data;
  final double animationValue;
  final int index;

  const OnboardingItem({
    super.key,
    required this.data,
    required this.animationValue,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (index == 1 || index == 3)...[
              _buildInformation(),
            ],
            /// Illustration (slide + scale)
            Transform.translate(
              offset: Offset(0, 40 * (1 - animationValue)),
              child: Transform.scale(
                scale: 0.9 + (0.1 * animationValue),
                child: Opacity(
                  opacity: animationValue,
                  child: AppImage(data.illustration),
                ),
              ),
            ),
            if (index == 0 || index == 2)...[
              _buildInformation(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInformation() {
    return Column(
      children: [
        /// Title
        Opacity(
          opacity: animationValue,
          child: Text(
            data.title,
            textAlign: TextAlign.center,
            style: AppTextStyle.textHeadingH1.copyWith(
              color: PrimaryColor.s600,
            ),
          ),
        ),
        const Gap(12),
        /// Description
        Opacity(
          opacity: animationValue,
          child: Text(
            data.description,
            textAlign: TextAlign.center,
            style: AppTextStyle.textCaptionC4.copyWith(
              color: Color(0xff262626),
            ),
          ),
        ),
      ],
    );
  }
}
