import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/forgot_change_password_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/forgot_change_password_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/widgets/forgot_change_password_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/widgets/forgot_change_password_repass_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/widgets/forgot_change_password_submit_button.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/widgets/forgot_change_password_success_dialog.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/widgets/countdown_expired_time_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/widgets/otp_expired_dialog.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_hotline/app_hotline_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/rules/password_rules.dart';

@RoutePage()
class ForgotChangePasswordPage extends BasePage<ForgotChangePasswordViewModel, ForgotChangePasswordState> {
  final String otp;
  final String areaCode;
  final String phone;
  final int expireTime;

  const ForgotChangePasswordPage({
    super.key,
    required this.otp,
    required this.areaCode,
    required this.phone,
    required this.expireTime,
  });

  @override
  BasePageState createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState
    extends BasePageState<ForgotChangePasswordPage, ForgotChangePasswordViewModel, ForgotChangePasswordState> {
  @override
  Widget builder(BuildContext context, ForgotChangePasswordViewModel viewModel, ForgotChangePasswordState state) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(),
      bottomNavigationBar: AppHotlineWidget(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(48),
              Text(LocaleKeys.create_new_password.tr(), style: AppTextStyle.textHeadingH0),
              Gap(12),
              BlocSelector<ForgotChangePasswordViewModel, ForgotChangePasswordState, bool>(
                selector: (state) {
                  return state.blockTimer;
                },
                builder: (context, blockTimer) {
                  return CountdownExpiredTimeWidget(
                    initialDurationSeconds: widget.expireTime,
                    mainAxisAlignment: MainAxisAlignment.start,
                    onExpired: () {
                      if (!blockTimer) {
                        showOtpExpiredDialog(context, () {
                          context.router.popUntil((route) => route.settings.name == ForgotConfirmPhoneRoute.name);
                        });
                      }
                    },
                  );
                },
              ),
              Gap(36),
              BlocBuilder<ForgotChangePasswordViewModel, ForgotChangePasswordState>(
                buildWhen: (previous, current) => previous.password != current.password,
                builder: (context, state) {
                  return ForgotChangePasswordInput(
                    onChanged: (v) => viewModel.onChangedPassword(v),
                    initialValue: state.password,
                  );
                },
              ),
              Gap(16),
              BlocBuilder<ForgotChangePasswordViewModel, ForgotChangePasswordState>(
                buildWhen: (previous, current) =>
                    previous.rePassword != current.rePassword || previous.password != current.password,
                builder: (context, state) {
                  return ForgotChangePasswordRepassInput(
                    onChanged: (v) => viewModel.onChangedConfirmPassword(v),
                    password: state.password,
                    initialValue: state.rePassword,
                  );
                },
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 24),
                child: BlocSelector<ForgotChangePasswordViewModel, ForgotChangePasswordState, String>(
                  selector: (state) {
                    return state.password;
                  },
                  builder: (context, state) {
                    return PasswordRules(password: state);
                  },
                ),
              ),
              BlocSelector<ForgotChangePasswordViewModel, ForgotChangePasswordState, bool>(
                builder: (context, state) {
                  return ForgotChangePasswordSubmitButton(
                    onTap: () async {
                      final result = await viewModel.onTapContinue();
                      if (result != null && context.mounted) {
                        showForgotChangePasswordSuccessDialog(
                          context,
                          () => context.router.replaceAll([LoginRoute()]),
                        );
                      }
                    },
                    isActive: state,
                  );
                },
                selector: (ForgotChangePasswordState state) {
                  return state.activeButton;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
