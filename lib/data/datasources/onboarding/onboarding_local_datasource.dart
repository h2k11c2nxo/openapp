import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/storage/app_preferences.dart';

@LazySingleton()
class OnboardingLocalDatasource {
  final AppPreferences appPreferences;
  const OnboardingLocalDatasource(this.appPreferences);

  void setOnboardingCompleted(bool completed) {
    appPreferences.set(StorageKeys.onboardingCompleted, completed);
  }

  bool getOnboardingCompleted() {
    return appPreferences.get(StorageKeys.onboardingCompleted) ?? false;
  }
}