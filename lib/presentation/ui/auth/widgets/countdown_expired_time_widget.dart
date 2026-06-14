import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class CountdownExpiredTimeWidget extends StatelessWidget {
  final int initialDurationSeconds;
  final VoidCallback? onExpired;
  final MainAxisAlignment mainAxisAlignment;
  const CountdownExpiredTimeWidget({super.key, required this.initialDurationSeconds, this.onExpired, this.mainAxisAlignment = MainAxisAlignment.center});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        AppImage(Assets.icons.icInfoCircle, width: 16, height: 16),
        const Gap(4),
        Text(
          'OTP có hiệu lực trong:',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
              ),
        ),
        const Gap(4),
        TweenAnimationBuilder<Duration>(
          duration: Duration(seconds: initialDurationSeconds),
          tween: Tween(begin:  Duration(seconds: initialDurationSeconds), end: Duration.zero),
          onEnd: () {
            onExpired?.call();
          },
          builder: (context, value, child) {
            final minutes = value.inMinutes.remainder(60).toString().padLeft(2, '0');
            final seconds = value.inSeconds.remainder(60).toString().padLeft(2, '0');
            return Text(
              '$minutes:$seconds',
              style: AppTextStyle.textBodyB5.copyWith(color: AppColors.textActivePrimary)
            );
          },
        ),
      ],
    );
  }
}
