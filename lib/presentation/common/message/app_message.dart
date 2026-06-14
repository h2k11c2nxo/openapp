import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/enums/app_message_type.dart';
import 'package:mp_driverplus_app/core/models/core_message.dart';

class AppMessage {
  final String? icon;
  final String? title;
  final String content;
  final bool isSingleLine;
  final bool useBgColor;
  final Widget? iconWidget;

  final AppMessageType messageType;

  AppMessage(
      this.title,
      this.content, {
        this.icon,
        this.messageType = AppMessageType.success,
        this.isSingleLine = false,
        this.useBgColor = false,
        this.iconWidget,
      });

  AppMessage.success(
      this.content, {
        this.icon,
        this.title,
        this.iconWidget,
        this.isSingleLine = false,
        this.useBgColor = false,
      }) : messageType = AppMessageType.success;

  AppMessage.error(
      this.content, {
        this.icon,
        this.title,
        this.iconWidget,
        this.isSingleLine = false,
        this.useBgColor = false,
      }) : messageType = AppMessageType.error;

  AppMessage.errorCustom(
      this.content, {
        this.icon,
        this.title,
        this.iconWidget,
        this.isSingleLine = false,
        this.useBgColor = false,
      }) : messageType = AppMessageType.errorCustom;
}