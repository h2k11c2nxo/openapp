import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';

class OtpCoundownTimer extends StatelessWidget {
  final bool canResendOtp;
  final int resendOtpSeconds;
  final void Function() onResendOtp;
  const OtpCoundownTimer({super.key, required this.canResendOtp, required this.resendOtpSeconds, required this.onResendOtp});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: canResendOtp
          ? RichText(
        text: TextSpan(
          text: LocaleKeys.not_receive_otp.tr(),
          style: AppTextStyle.textBodyB5.copyWith(color: AppColors.textTertiary),
          children: [
            TextSpan(
              text: LocaleKeys.resend.tr(),
              style: AppTextStyle.textBodyB5.copyWith(color: AppColors.textProcessing),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  onResendOtp.call();
                },
            ),
          ],
        ),
        textAlign: TextAlign.center,
      )
          : RichText(
        text: TextSpan(
          text: LocaleKeys.resend_otp_after.tr(),
          style: AppTextStyle.textBodyB5.copyWith(color: AppColors.textTertiary),
          children: [
            TextSpan(text: '${resendOtpSeconds}s', style: AppTextStyle.textSubtitleS5),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
