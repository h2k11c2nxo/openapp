import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';

class BottomMultiButtonCustom extends StatelessWidget {
  const BottomMultiButtonCustom({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 16, right: 16, left: 16, bottom: 36),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topRight: Radius.circular(8), topLeft: Radius.circular(8)),
        color: AppColors.textWhite,
        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 12, offset: Offset(0, -4))],
      ),
      child: child,
    );
  }
}
