import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_phone/confirm_phone_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_phone/confirm_phone_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_phone/widgets/confirm_phone_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_phone/widgets/confirm_phone_submit_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_bar/app_bar_custom.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_hotline/app_hotline_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

@RoutePage()
class ConfirmPhonePage extends BasePage<ConfirmPhoneViewModel, ConfirmPhoneState> {
  const ConfirmPhonePage({super.key});

  @override
  BasePageState createState() => _ConfirmPhonePageState();
}

class _ConfirmPhonePageState extends BasePageState<ConfirmPhonePage, ConfirmPhoneViewModel, ConfirmPhoneState> {
  @override
  Widget builder(BuildContext context, ConfirmPhoneViewModel viewModel, ConfirmPhoneState state) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.bgBase,
      bottomNavigationBar: AppHotlineWidget(),
      appBar: AppBarCustom(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(46),
              Text(LocaleKeys.register.tr(), style: AppTextStyle.textHeadingH0),
              Gap(12),
              Text(
                LocaleKeys.register_cardoctor_plus.tr(),
                style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textTertiary),
              ),
              Gap(36),
              BlocBuilder<ConfirmPhoneViewModel, ConfirmPhoneState>(
                buildWhen: (previous, current) => previous.phoneNumber != current.phoneNumber,
                builder: (context, state) {
                  return ConfirmPhoneInput(
                    onChanged: (v) => viewModel.onChangePhoneNumber(v),
                    initialValue: state.phoneNumber,
                  );
                },
              ),
              Gap(24),
              BlocBuilder<ConfirmPhoneViewModel, ConfirmPhoneState>(
                buildWhen: (previous, current) => previous.activeButton != current.activeButton,
                builder: (context, state) {
                  return ConfirmPhoneSubmitButton(
                    isActive: state.activeButton, onTap: () async {
                    final result = await viewModel.sendOtp();
                    if (result?.retryTime != null && context.mounted) {
                      context.pushRoute(
                        OtpRoute(
                          phoneNumber: state.phoneNumber,
                          areaCode: state.countryCode,
                          otpType: OtpType.register,
                          remainingTime: result!.retryTime!,
                        ),
                      );
                    }
                  },

                  );
                },
              ),
              Gap(20),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: '${LocaleKeys.have_account.tr()} ',
                    style: AppTextStyle.textCaptionC5,
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.router.replaceAll([LoginRoute()]);
                          },
                        text: LocaleKeys.login.tr(),
                        style: AppTextStyle.textSubtitleS5.copyWith(color: AppColors.buttonBackgroundPrimary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
