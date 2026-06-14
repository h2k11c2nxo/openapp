import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  // Không được sửa dòng Order này nếu không hiểu!
  // ignore: invalid_annotation_target
  @Order(-4)
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}

enum StorageKeys {
  keyAccessToken,
  keyRefreshToken,
  keyIdToken,
  keyFirstLoginChallenge,
  keyIdentifier,
  keyDeviceToken,
  firebase,
  onBoarding,
  isRegisterdNotification,
  deviceId,
  keyTenantConfirm,
  tenantInfo,
  onboardingCompleted,
}

@LazySingleton(order: -3)
class AppPreferences {
  final SharedPreferences _preference;

  AppPreferences(this._preference);

  T? get<T>(StorageKeys key) {
    return _preference.get(key.name) as T?;
  }

  Future<void> set<T>(StorageKeys key, T value) async {
    if (value is String) {
      await _preference.setString(key.name, value);
    } else if (value is int) {
      await _preference.setInt(key.name, value);
    } else if (value is double) {
      await _preference.setDouble(key.name, value);
    } else if (value is bool) {
      await _preference.setBool(key.name, value);
    }
  }

  void invoke(StorageKeys key) {
    _preference.remove(key.name);
  }

  String? getString(String key) {
    String? value = _preference.getString(key);
    if (value?.isEmpty == true) value = null;
    return value;
  }

  void setString(String key, String value) async {
    await _preference.setString(key, value);
    if (kDebugMode) {
      debugPrint("Saved string for key : $key and value : $value");
    }
  }

  bool _value = false;

  bool get value => _value;

  void setValue(bool newValue) {
    _value = newValue;
    _saveToPrefs(newValue);
  }

  void _saveToPrefs(bool val) {
    _preference.setBool('singleton_value', val);
  }

  void loadFromPrefs() {
    _value = _preference.getBool('singleton_value') ?? false;
  }

  void clear() async {
    _preference.remove('singleton_value');
    _value = false;
  }
}
