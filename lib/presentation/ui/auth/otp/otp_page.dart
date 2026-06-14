import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/core/error/error_code.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/otp/otp_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/otp/otp_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/otp/widgets/lock_verify_otp_dialog.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/otp/widgets/otp_coundown_timer.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/otp/widgets/otp_submit_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_bar/app_bar_custom.dart';
import 'package:mp_driverplus_app/presentation/widgets/pinput/app_pinput.dart';

@RoutePage()
class OtpPage extends BasePage<OtpViewModel, OtpState> {
  final String phoneNumber;
  final String areaCode;
  final OtpType otpType;
  final int remainingTime;
  const OtpPage({
    super.key,
    required this.phoneNumber,
    required this.areaCode,
    required this.otpType,
    required this.remainingTime,
  });

  @override
  BasePageState createState() => _OtpPageState();
}

class _OtpPageState extends BasePageState<OtpPage, OtpViewModel, OtpState> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    viewModel.syncData(widget.phoneNumber, widget.areaCode, widget.otpType);
    viewModel.startResendOtpTimer(widget.remainingTime);
  }

  @override
  void handleError(BuildContext context, Object? error, [StackTrace? stackTrace]) {
    if (error is ServerError && (error.errorCode == ErrorCode.iam005.name)) {
      showLockVerifyOtpDialog(context, () {
        context.router.replaceAll([LoginRoute()]);
      });
    }
    super.handleError(context, error, stackTrace);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      viewModel.onResume();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget builder(BuildContext context, OtpViewModel viewModel, OtpState state) {
    return Scaffold(
      appBar: AppBarCustom(),
      body: Padding(
        padding: const EdgeInsets.only(top: 48, left: 16, right: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(LocaleKeys.confirm_otp.tr(), style: AppTextStyle.textHeadingH0),
              Gap(12),
              Text(
                LocaleKeys.confirm_otp_description.tr(),
                style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textTertiary),
              ),
              Gap(24),
              Center(
                child: AppPinPut(
                  length: 6,
                  onChanged: (value) {
                    viewModel.onChangedOtpCode(value);
                  },
                ),
              ),
              Gap(16),
              BlocBuilder<OtpViewModel, OtpState>(
                buildWhen: (previous, current) =>
                    previous.resendOtpSeconds != current.resendOtpSeconds ||
                    previous.canResendOtp != current.canResendOtp,
                builder: (context, state) {
                  return OtpCoundownTimer(
                    canResendOtp: state.canResendOtp,
                    resendOtpSeconds: state.resendOtpSeconds,
                    onResendOtp: () => viewModel.sendOtp(showMessage: true),
                  );
                },
              ),
              Gap(24),
              BlocBuilder<OtpViewModel, OtpState>(
                buildWhen: (previous, current) => previous.isActive != current.isActive,
                builder: (context, state) {
                  return OtpSubmitButton(
                    onPressed: () async {
                      final result = await viewModel.verifyOtp();
                      if (result?.expireTime != null && context.mounted) {
                        if (widget.otpType == OtpType.forgotPassword) {
                          context.router.replace(
                            ForgotChangePasswordRoute(
                              otp: state.otpCode,
                              areaCode: state.areaCode,
                              phone: state.phoneNumber,
                              expireTime: result!.expireTime!,
                            ),
                          );
                        } else {
                          context.router.replace(
                            ConfirmRegisterRoute(
                              phone: state.phoneNumber,
                              areaCode: state.areaCode,
                              otpCode: state.otpCode,
                              expireTime: result!.expireTime!,
                            ),
                          );
                        }
                      }
                    },
                    isActive: state.isActive,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
