import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/core/logger/logger.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/login/login_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/login/login_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/login/widgets/login_button_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/login/widgets/login_for_got_password_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/login/widgets/login_header_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_hotline/app_hotline_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/tap_detector/single_tap_detector.dart';

import 'widgets/login_input_password_widget.dart';
import 'widgets/login_input_phone_widget.dart';

@RoutePage()
class LoginPage extends BasePage<LoginViewModel, LoginState> {
  const LoginPage({super.key});

  @override
  BasePageState createState() => _LoginPageState();
}

class _LoginPageState extends BasePageState<LoginPage, LoginViewModel, LoginState> {
  @override
  Widget builder(BuildContext context, LoginViewModel viewModel, LoginState state) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.bgBase,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LoginHeaderWidget(),
            Gap(36),
            BlocSelector<LoginViewModel, LoginState, String>(
              selector: (state) => state.phone,
              builder: (context, phone) {
                return LoginInputPhoneWidget(onChangePhone: viewModel.onChangedPhone);
              },
            ),
            Gap(16),
            BlocSelector<LoginViewModel, LoginState, String>(
              selector: (state) => state.password,
              builder: (context, password) {
                return LoginInputPasswordWidget(onChangePassword: viewModel.onChangedPassword);
              },
            ),
            Gap(8),
            LoginForGotPasswordWidget(),
            Gap(24),
            BlocBuilder<LoginViewModel, LoginState>(
              builder: (context, state) {
                return LoginButtonWidget(
                  isActive: state.isActive,
                  onTap: () async {
                    await viewModel.login();
                  },
                );
              },
            ),
            Gap(24),
            _buildNoAccount(),
          ],
        ).paddingOnly(left: 16, right: 16, top: MediaQuery.of(context).padding.top + 48),
      ),
      bottomNavigationBar: AppHotlineWidget(),
    );
  }

  Widget _buildNoAccount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(LocaleKeys.no_account.tr(), style: AppTextStyle.textCaptionC5),
        SingleTapDetector(
          onTap: () => context.pushRoute(const ConfirmPhoneRoute()),
          child: Text(LocaleKeys.register.tr(), style: AppTextStyle.textHeadingH5.copyWith(color: PrimaryColor.s600)),
        ),
      ],
    );
  }
}
