import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/storage/app_preferences.dart';

@LazySingleton()
class AuthLocalDatasource {
  final AppPreferences appPreferences;
  const AuthLocalDatasource(this.appPreferences);

  void saveDualToken({String? accessToken, String? refreshToken}) {
    if (accessToken != null && refreshToken != null) {
      appPreferences.set(StorageKeys.keyAccessToken, accessToken);
      appPreferences.set(StorageKeys.keyRefreshToken, refreshToken);
    }
  }

  Future<bool> checkLogin() async {
    return appPreferences.get(StorageKeys.keyIdToken) != null ? true : false;
  }
}
