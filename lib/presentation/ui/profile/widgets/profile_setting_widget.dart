import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/model/profile_item_section.dart';
import 'package:mp_driverplus_app/presentation/ui/profile/widgets/profile_section_item_widget.dart';

class ProfileSettingWidget extends StatelessWidget {
  const ProfileSettingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(LocaleKeys.setting.tr(), style: AppTextStyle.textHeadingH2),
        Gap(14),
        _buildItem(),
      ],
    );
  }

  Widget _buildItem() {
    final items = [
      ProfileItemSection(iconUrl: Assets.icons.icKey, title: LocaleKeys.change_password.tr(), actionTap: () {}),
      ProfileItemSection(iconUrl: Assets.icons.icPolicy, title: LocaleKeys.policy_terms.tr(), actionTap: () {}),
      ProfileItemSection(
        iconUrl: Assets.icons.icCenterSupport,
        title: LocaleKeys.support_center.tr(),
        actionTap: () {},
      ),
    ];
    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = items[index];
        return ProfileSectionItemWidget(
          iconUrl: item.iconUrl,
          title: item.title,
          onTapAction: item.actionTap,
        ).paddingSymmetric(vertical: 12);
      },
      separatorBuilder: (context, index) => Gap(12),
      itemCount: items.length,
    );
  }
}
