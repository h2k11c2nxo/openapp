import 'package:auto_route/auto_route.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/core/storage/app_preferences.dart';
import 'package:mp_driverplus_app/injection_container.dart';

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final token = getIt<AppPreferences>().get(StorageKeys.keyIdToken);
    // if (token != null) {
    //   resolver.next();
    // } else {
    //   resolver.redirectUntil(LoginRoute());
    // }
    resolver.next();
  }
}
