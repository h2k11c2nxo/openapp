import 'package:internet_connection_checker/internet_connection_checker.dart';

class AppCheckInternetService {
  AppCheckInternetService._privateConstructor();
  static final AppCheckInternetService _instance = AppCheckInternetService._privateConstructor();
  static AppCheckInternetService get instance => _instance;

  bool _hasInternet = true;

  bool get hasInternet => _hasInternet;

  void init() {
    InternetConnectionChecker.instance.onStatusChange.listen((status) async {
      _hasInternet = status == InternetConnectionStatus.connected;
    });
  }

  Future<bool> get hasDisconnected async => (await InternetConnectionChecker.instance.hasConnection) == false;
}
