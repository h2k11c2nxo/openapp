import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class NoDataWidget extends StatelessWidget {
  const NoDataWidget({super.key, this.isNotification = false});
  final bool isNotification;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Gap(80),
          AppImage('Assets.images.imgOrderNoData', width: 120, height: 120),
          Gap(16),
          Text(
            isNotification
                ? 'Không có thông báo nào. Thông báo mới nhất sẽ được hiển thị ở đây'
                : 'LocaleKeys.no_data.tr()',
            style: AppTextStyle.textSubtitleS5,
          ),
        ],
      ),
    );
  }
}
