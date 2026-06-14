import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';

class BottomButtonCustom extends StatelessWidget {
  const BottomButtonCustom({super.key, required this.title, required this.onTapButton, this.isActiveButton = false});

  final String title;
  final VoidCallback onTapButton;
  final bool isActiveButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 16, right: 16, left: 16, bottom: 36),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topRight: Radius.circular(8), topLeft: Radius.circular(8)),
        color: AppColors.textWhite,
        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 12, offset: Offset(0, -4))],
      ),
      child: AppButton.text(
        title: title,
        appButtonSize: AppButtonSize.medium(),
        onPress: isActiveButton
            ? () {
                onTapButton.call();
              }
            : null,
        appButtonColor: AppButtonColor.custom(backgroundColor: AppColors.bgActive, contentColor: AppColors.textWhite),
      ),
    );
  }
}
