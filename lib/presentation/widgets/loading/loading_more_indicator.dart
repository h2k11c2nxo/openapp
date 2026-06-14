import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';

class LoadMoreIndicator extends StatelessWidget {
  final double? height;
  final Color? color;

  const LoadMoreIndicator({super.key, this.height = 80, this.color = AppColors.bgBase});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Container(
        alignment: Alignment.center,
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            backgroundColor: color,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.loadingPrimary),
          ),
        ),
      ),
    );
  }
}
