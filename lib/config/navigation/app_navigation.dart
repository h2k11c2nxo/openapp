import 'package:auto_route/auto_route.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/config/navigation/guards/auth_guard.dart';

final AppNavigation appNavigation = AppNavigation();

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppNavigation extends RootStackRouter {
  AppNavigation() : super();
  @override
  RouteType get defaultRouteType => RouteType.custom(
    transitionsBuilder: TransitionsBuilders.noTransition,
    duration: Duration.zero,
    reverseDuration: Duration.zero,
  );
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: ConfirmPhoneRoute.page),
    AutoRoute(page: ConfirmRegisterRoute.page),
    AutoRoute(page: OtpRoute.page),
    AutoRoute(page: ForgotConfirmPhoneRoute.page),
    AutoRoute(page: ForgotChangePasswordRoute.page),
    AutoRoute(page: ProfileRoute.page),
    AutoRoute(page: MainRoute.page, guards: [AuthGuard()]),
    
    AutoRoute(page: PersonalProfileRoute.page),];
}
