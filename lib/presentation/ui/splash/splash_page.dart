import 'package:auto_route/auto_route.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'splash_view_model.dart';

@RoutePage()
class SplashPage extends BasePage<SplashViewModel, SplashState> {
  const SplashPage({super.key});

  @override
  BasePageState createState() => _SplashPageState();
}

class _SplashPageState extends BasePageState<SplashPage, SplashViewModel, SplashState> {
  @override
  Widget builder(BuildContext context, SplashViewModel viewModel, SplashState state) {
    return Scaffold(
      backgroundColor: Color(0xFF1271FF),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.imgSplash.provider(), fit: BoxFit.fill),
        ),
      ),
    );
  }
}
