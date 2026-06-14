import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';

class LoadingIndicatorWidget extends StatelessWidget {
  final Color color;

  const LoadingIndicatorWidget({super.key, this.color = AppColors.textActivePrimary});

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.threeArchedCircle(color: color, size: 50);
  }
}
