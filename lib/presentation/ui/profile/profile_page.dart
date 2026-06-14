import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/core/extensions/context_extensions.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/profile_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/widgets/profile_header_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/widgets/profile_popup_logout_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/widgets/profile_setting_widget.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/widgets/profile_utilities_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

@RoutePage()
class ProfilePage extends BasePage<ProfileViewModel, ProfileState> {
  const ProfilePage({super.key});

  @override
  BasePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends BasePageState<ProfilePage, ProfileViewModel, ProfileState> {
  @override
  Widget builder(BuildContext context, ProfileViewModel viewModel, ProfileState state) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: BlocBuilder<ProfileViewModel, ProfileState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProfileHeaderWidget(),
                Gap(20),
                ProfileUtilitiesWidget(),
                Gap(16),
                Divider(color: AppColors.borderPrimary),
                Gap(16),
                ProfileSettingWidget(),
                Gap(20),
                AppButton.text(
                  title: LocaleKeys.logout.tr(),
                  appButtonSize: AppButtonSize.medium(),
                  onPress: () {
                    showLogoutDialog(
                      context,
                      onTapButton: () async {
                        await viewModel.logout();
                      },
                    );
                  },
                  appButtonColor: AppButtonColor.custom(
                    backgroundColor: AppColors.bgSecondary,
                    contentColor: AppColors.textPrimary,
                  ),
                ),
                Gap(150),
              ],
            ).paddingOnly(top: context.mediaQueryPadding.top + 60, left: 16, right: 16);
          },
        ),
      ),
    );
  }
}
