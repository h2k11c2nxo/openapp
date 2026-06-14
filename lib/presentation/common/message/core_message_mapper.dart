import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/models/core_message.dart' show CoreMessage;
import 'app_message.dart';

class CoreMessageMapper {
  static AppMessage toApp(CoreMessage msg, {Widget? icon}) {
    return AppMessage(
      msg.title,
      msg.content,
      icon: msg.icon,
      messageType: msg.messageType,
      isSingleLine: msg.isSingleLine,
      useBgColor: msg.useBgColor,
      iconWidget:icon,
    );
  }
}
