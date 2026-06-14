

import 'package:mp_driverplus_app/core/enums/app_message_type.dart';

class CoreMessage {
  final String? icon;
  final String? title;
  final String content;
  final bool isSingleLine;
  final bool useBgColor;
  final AppMessageType messageType;

  const CoreMessage(
      this.title,
      this.content, {
        this.icon,
        this.messageType = AppMessageType.success,
        this.isSingleLine = false,
        this.useBgColor = false,
      });

  CoreMessage.success(
      this.content, {
        this.icon,
        this.title,
        this.isSingleLine = false,
        this.useBgColor = false,
      }) : messageType = AppMessageType.success;

  CoreMessage.error(
      this.content, {
        this.icon,
        this.title,
        this.isSingleLine = false,
        this.useBgColor = false,
      }) : messageType = AppMessageType.error;

  CoreMessage.errorCustom(
      this.content, {
        this.icon,
        this.title,
        this.isSingleLine = false,
        this.useBgColor = false,
      }) : messageType = AppMessageType.errorCustom;
}
