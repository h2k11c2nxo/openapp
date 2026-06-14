import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_confirm_phone/forgot_confirm_phone_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_confirm_phone/forgot_confirm_phone_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_confirm_phone/widgets/forgot_confirm_phone_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_confirm_phone/widgets/forgot_confirm_phone_submit_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_bar/app_bar_custom.dart';

@RoutePage()
class ForgotConfirmPhonePage extends BasePage<ForgotConfirmPhoneViewModel, ForgotConfirmPhoneState> {
  const ForgotConfirmPhonePage({super.key});

  @override
  BasePageState createState() => _ConfirmPhonePageState();
}

class _ConfirmPhonePageState
    extends BasePageState<ForgotConfirmPhonePage, ForgotConfirmPhoneViewModel, ForgotConfirmPhoneState> {
  @override
  Widget builder(BuildContext context, ForgotConfirmPhoneViewModel viewModel, ForgotConfirmPhoneState state) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.bgBase,
      appBar: AppBarCustom(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(48),
              Text(LocaleKeys.forgot_password.tr(), style: AppTextStyle.textHeadingH0),
              Gap(12),
              Text(
                LocaleKeys.input_phone_forgot_password.tr(),
                style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textTertiary),
              ),
              Gap(36),
              BlocBuilder<ForgotConfirmPhoneViewModel, ForgotConfirmPhoneState>(
                buildWhen: (previous, current) => previous.phoneNumber != current.phoneNumber,
                builder: (context, state) {
                  return ForgotConfirmPhoneInput(
                    onChanged: (v) => viewModel.onChangePhoneNumber(v),
                    initialValue: state.phoneNumber,
                  );
                },
              ),
              Gap(24),
              BlocBuilder<ForgotConfirmPhoneViewModel, ForgotConfirmPhoneState>(
                buildWhen: (previous, current) => previous.activeButton != current.activeButton,
                builder: (context, state) {
                  return ForgotConfirmPhoneSubmitButton(
                    activeButton: state.activeButton,
                    onTap: () async {
                      final result = await viewModel.sendOtp();
                      if (result?.retryTime != null && context.mounted) {
                        context.pushRoute(
                          OtpRoute(
                            phoneNumber: state.phoneNumber,
                            areaCode: state.countryCode,
                            otpType: OtpType.forgotPassword,
                            remainingTime: result!.retryTime!,
                          ),
                        );
                      }
                    },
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
