import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/error/error_code.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/confirm_register_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/confirm_register_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_button.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_checkbox.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_coupon_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_name_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_password_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_province_picker.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/confirm_register_repass_input.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/register_fail_dialog.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/widgets/register_success_dialog.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/widgets/countdown_expired_time_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/widgets/otp_expired_dialog.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_bar/app_bar_custom.dart';
import 'package:mp_driverplus_app/presentation/widgets/rules/password_rules.dart';

@RoutePage()
class ConfirmRegisterPage extends BasePage<ConfirmRegisterViewModel, ConfirmRegisterState> {
  final String phone;
  final String areaCode;
  final String otpCode;
  final int expireTime;

  const ConfirmRegisterPage({
    super.key,
    required this.phone,
    required this.areaCode,
    required this.otpCode,
    required this.expireTime,
  });

  @override
  BasePageState createState() => _ConfirmRegisterPageState();
}

class _ConfirmRegisterPageState extends BasePageState<ConfirmRegisterPage, ConfirmRegisterViewModel, ConfirmRegisterState> {
  @override
  void initState() {
    super.initState();
    viewModel.getProvince();
  }

  @override
  void handleError(BuildContext context, Object? error, [StackTrace? stackTrace]) {
    if (error is ServerError &&
        (error.errorCode == ErrorCode.iam006.name || error.errorCode == ErrorCode.iam007.name)) {
      viewModel.lockTimer();
      showRegisterFailDialog(context, () {
        context.router.replaceAll([LoginRoute()]);
      });
    }
    super.handleError(context, error, stackTrace);
  }

  @override
  Widget builder(BuildContext context, ConfirmRegisterViewModel viewModel, ConfirmRegisterState state) {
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
              Gap(46),
              Text(LocaleKeys.final_register.tr(), style: AppTextStyle.textHeadingH0),
              Gap(12),
              BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
                buildWhen: (previous, current) => previous.lockTimer != current.lockTimer,
                builder: (context, state) {
                  return CountdownExpiredTimeWidget(
                    initialDurationSeconds: widget.expireTime,
                    mainAxisAlignment: MainAxisAlignment.start,
                    onExpired: () {
                      if (!state.lockTimer) {
                        showOtpExpiredDialog(context, () {
                          context.router.popUntil((route) => route.settings.name == ConfirmPhoneRoute.name);
                        });
                      }
                    },
                  );
                },
              ),
              Gap(24),
              _buildRegisterForm(),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 24),
                child: BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
                  buildWhen: (previous, current) => previous.password != current.password,
                  builder: (context, state) {
                    return PasswordRules(password: state.password);
                  },
                ),
              ),
              BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
                buildWhen: (previous, current) => previous.acceptTerms != current.acceptTerms,
                builder: (context, state) {
                  return ConfirmRegisterCheckbox(
                    onChanged: (bool value) {
                      viewModel.updateAcceptTerms(value);
                    },
                    value: state.acceptTerms,
                  );
                },
              ),
              Gap(24),
              BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
                buildWhen: (previous, current) => previous.activeButton != current.activeButton,
                builder: (context, state) {
                  return ConfirmRegisterButton(
                    onPressed: () async {
                      final result = await viewModel.register(
                        phone: widget.phone,
                        areaCode: widget.areaCode,
                        otp: widget.otpCode,
                      );
                      if (result != null && context.mounted) {
                        showRegisterSuccessDialog(context, () {
                          context.router.replaceAll([LoginRoute()]);
                        });
                      }
                    },
                    isActive: state.activeButton,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      spacing: 16,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
          buildWhen: (previous, current) => previous.displayName != current.displayName,
          builder: (context, state) {
            return ConfirmRegisterNameInput(
              onChanged: (v) => viewModel.updateDisplayName(v),
              initialValue: state.displayName,
            );
          },
        ),
        BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
          buildWhen: (previous, current) => previous.password != current.password,
          builder: (context, state) {
            return ConfirmRegisterPasswordInput(
              onChanged: (v) => viewModel.updatePassword(v),
              initialValue: state.password,
            );
          },
        ),
        BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
          buildWhen: (previous, current) =>
              previous.password != current.password || previous.confirmPassword != current.confirmPassword,
          builder: (context, state) {
            return ConfirmRegisterRepassInput(
              password: state.password,
              initialValue: state.confirmPassword,
              onChanged: (v) => viewModel.updateConfirmPassword(v),
            );
          },
        ),
        BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
          buildWhen: (previous, current) =>
              previous.province != current.province || previous.provinceList != current.provinceList,
          builder: (context, state) {
            return ConfirmRegisterProvincePicker(
              initialData: state.province,
              listData: state.provinceList,
              onSelect: (int? p1) {
                viewModel.updateProvince(p1);
              },
            );
          },
        ),
        BlocBuilder<ConfirmRegisterViewModel, ConfirmRegisterState>(
          buildWhen: (previous, current) => previous.referralCode != current.referralCode,
          builder: (context, state) {
            return ConfirmRegisterCouponInput(
              onChanged: (v) => viewModel.updateReferralCode(v),
              initialValue: state.referralCode,
            );
          },
        ),
      ],
    );
  }
}
