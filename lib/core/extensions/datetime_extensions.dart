import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum DateTimeType {
  date('dd/MM/yyyy'),
  MMddyyyy('MM/dd/yyyy'),
  yyyyMMdd('yyyy-MM-dd'),
  time('hh:mm:ss'),
  dateSimplify('yyyyMMdd'),
  dateFull('MM/dd/yyyy hh:mm:ss'),
  dateFullVietNameStyle('dd/MM/yyyy hh:mm:ss');

  const DateTimeType(this.dateFormat);

  final String dateFormat;
}

extension DatetimeExtensions on DateTime? {
  String? toIsoString() {
    if (this == null) return null;
    return this!.toUtc().toIso8601String();
  }
}

extension StringToDateExtensions on String {
  DateTime? toDate([DateTimeType type = DateTimeType.date]) {
    try {
      if (type == DateTimeType.dateSimplify) {
        return DateTime.parse(this);
      }
      return DateFormat(type.dateFormat, 'en').parse(this);
    } catch (e) {
      return null;
    }
  }

  bool isDate([DateTimeType type = DateTimeType.date]) {
    return toDate(type) != null;
  }
}
