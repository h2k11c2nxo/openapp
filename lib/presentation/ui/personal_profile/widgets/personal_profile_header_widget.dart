import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/profile_entity.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class PersonalProfileHeaderWidget extends StatelessWidget {
  const PersonalProfileHeaderWidget({super.key, this.profile});
  final ProfileEntity? profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Color(0x339C9C9C), blurRadius: 20, offset: Offset(0, 1), spreadRadius: 0),
          BoxShadow(color: Color(0x199C9C9C), blurRadius: 20, offset: Offset(0, 1), spreadRadius: 0),
          BoxShadow(color: Color(0x149C9C9C), blurRadius: 20, offset: Offset(0, 1), spreadRadius: 0),
        ],
        color: BaseColor.white,
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Stack(
              children: [
                AppImage('', width: 94, height: 94, borderRadius: BorderRadius.circular(9999)),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.all(6),
                    alignment: Alignment.bottomRight,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: BaseColor.white),
                    child: AppImage(Assets.icons.icCamera, width: 20, height: 20),
                  ),
                ),
              ],
            ),
          ),
          Gap(8),
          Text(profile?.fullName ?? '', style: AppTextStyle.textSubtitleS4),
          Gap(2),
          Text('0364764815', style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textTertiary)),
        ],
      ),
    );
  }
}
