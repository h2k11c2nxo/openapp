import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/ui/personal_profile/personal_profile_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/personal_profile/widgets/personal_profile_popup_success_delete_account_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_bar/app_bar_custom.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

import 'widgets/personal_profile_city_input_widget.dart';
import 'widgets/personal_profile_header_widget.dart';
import 'widgets/personal_profile_name_input_widget.dart';
import 'widgets/personal_profile_popup_delete_account_widget.dart';

@RoutePage()
class PersonalProfilePage extends BasePage<PersonalProfileViewModel, PersonalProfileState> {
  const PersonalProfilePage({super.key});

  @override
  BasePageState createState() => _PersonalProfilePageState();
}

class _PersonalProfilePageState extends BasePageState<PersonalProfilePage, PersonalProfileViewModel, PersonalProfileState> {
  late TextEditingController textEditingController;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
  }

  @override
  Widget builder(BuildContext context, PersonalProfileViewModel viewModel, PersonalProfileState state) {
    return Scaffold(
      appBar: AppBarCustom(
        title: LocaleKeys.personal_profile.tr(),
        actions: [Divider(color: AppColors.borderPrimary)],
      ),
      body: SingleChildScrollView(
        child: BlocBuilder<PersonalProfileViewModel, PersonalProfileState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Gap(20),
                PersonalProfileHeaderWidget(profile: state.profile),
                Gap(20),
                PersonalProfileNameInputWidget(name: state.profile?.fullName),
                Gap(16),
                PersonalProfileCityInputWidget(city: state.profile?.province),
                Gap(40),
                BlocBuilder<PersonalProfileViewModel, PersonalProfileState>(
                  builder: (context, state) {
                    return AppButton.text(
                      title: LocaleKeys.delete_account.tr(),
                      appButtonSize: AppButtonSize.medium(),
                      onPress: () async {
                        await showDeleteAccountDialog(
                          context,
                          onTapButton: () async {
                            await viewModel.deleteAccount();
                            if (context.mounted) {
                              await showDeleteSuccessAccountDialog(
                                context,
                                onTapButton: () {
                                  viewModel.logOut();
                                },
                              );
                            }
                          },
                          textController: textEditingController,
                        );
                      },
                      appButtonColor: AppButtonColor.custom(
                        backgroundColor: AppColors.bgSecondary,
                        contentColor: AppColors.textError,
                      ),
                    );
                  },
                ),
              ],
            ).paddingSymmetric(horizontal: 16);
          },
        ),
      ),
    );
  }
}
