import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        ModalBarrier(
          dismissible: false,
          color: Colors.black.withValues(alpha: 0.3),
        ),
        Align(
          alignment: Alignment.center,
          child: SpinKitRipple(
            color: AppColors.bgBase,
            size: 80,
          ),
        ),
      ],
    );
  }
}
