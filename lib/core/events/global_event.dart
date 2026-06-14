import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/models/core_message.dart';

@LazySingleton()
class GlobalEvent {
  final _messageController = StreamController<CoreMessage>.broadcast();
  final _logoutController = StreamController<bool>.broadcast();
  Stream<CoreMessage> get messageStream => _messageController.stream;
  Stream<bool> get logoutStream => _logoutController.stream;
  void onMessageReceived(CoreMessage message) => _messageController.add(message);
  void onLogoutReceived(bool shouldLogout) => _logoutController.add(shouldLogout);
}