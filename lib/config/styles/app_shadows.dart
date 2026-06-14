import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';

class AppShadow {
  static final boxShadow = [const BoxShadow(color: AppColors.bgSecondary, blurRadius: 3)];

  static final menuBoxShadow = [
    BoxShadow(
      color: BaseColor.black.withValues(alpha: 0.1),
      blurRadius: 15,
      spreadRadius: 0,
      offset: const Offset(4, 2),
    ),
  ];
}
