import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_shadows.dart';
import 'package:shimmer/shimmer.dart';

class LoadingRowShimmerWidget extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final double height;

  static const _defaultPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 6);

  const LoadingRowShimmerWidget({super.key, this.padding, this.height = 100});

  @override
  Widget build(BuildContext context) {
    final padding = this.padding ?? _defaultPadding;
    return Container(
      height: height,
      padding: padding,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), boxShadow: AppShadow.boxShadow),
        child: Shimmer.fromColors(
          baseColor: AppColors.bgBase,
          highlightColor: AppColors.bgNeutralLight,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: AppColors.loadingPrimary),
          ),
        ),
      ),
    );
  }
}
