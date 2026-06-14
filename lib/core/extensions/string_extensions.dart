import 'package:easy_localization/easy_localization.dart';
import 'package:mp_driverplus_app/config/flavors/flavors.dart';
import 'package:mp_driverplus_app/core/extensions/datetime_extensions.dart';

const _pdfExtension = 'pdf';
const _networkUriMethod = 'http';
const NUMBER_ONLY_PATTERN = r'[0-9]';
const NO_WHITE_SPACE_PATTERN = r'\s';
const NUMERIC_ONLY_PATTERN = '[0-9a-zA-Z]';

extension NullableStringExtensions on String? {
  bool get isNullOrEmpty => this?.isEmpty ?? true;

  bool get isNotNullOrEmpty => !isNullOrEmpty;

  bool get isNetworkUri {
    if (isNullOrEmpty) return false;
    return this!.startsWith(_networkUriMethod);
  }
}

extension StringExtensions on String {
  String get toSentenceCase {
    return length == 0
        ? ''
        : length == 1
        ? this[0].toUpperCase()
        : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String capitalize() {
    return isNotEmpty ? '${this[0].toUpperCase()}${substring(1)}' : this;
  }

  String convertVNtoText() {
    replaceAll(RegExp(r'[à|á|ạ|ả|ã|â|ầ|ấ|ậ|ẩ|ẫ|ă|ằ|ắ|ặ|ẳ|ẵ]'), 'a');

    replaceAll(RegExp(r'[è|é|ẹ|ẻ|ẽ|ê|ề|ế|ệ|ể|ễ]'), 'e');
    replaceAll(RegExp(r'[ì|í|ị|ỉ|ĩ]'), 'i');
    replaceAll(RegExp(r'[ò|ó|ọ|ỏ|õ|ô|ồ|ố|ộ|ổ|ỗ|ơ|ờ|ớ|ợ|ở|ỡ]'), 'o');
    replaceAll(RegExp(r'[ù|ú|ụ|ủ|ũ|ư|ừ|ứ|ự|ử|ữ]'), 'u');
    replaceAll(RegExp(r'[ỳ|ý|ỵ|ỷ|ỹ]'), 'y');
    replaceAll(RegExp(r'[đ]'), 'd');

    replaceAll(RegExp(r'[À|Á|Ạ|Ả|Ã|Â|Ầ|Ấ|Ậ|Ẩ|Ẫ|Ă|Ằ|Ắ|Ặ|Ẳ|Ẵ]'), 'A');
    replaceAll(RegExp(r'[È|É|Ẹ|Ẻ|Ẽ|Ê|Ề|Ế|Ệ|Ể|Ễ]'), 'E');
    replaceAll(RegExp(r'[Ì|Í|Ị|Ỉ|Ĩ]'), 'I');
    replaceAll(RegExp(r'[Ò|Ó|Ọ|Ỏ|Õ|Ô|Ồ|Ố|Ộ|Ổ|Ỗ|Ơ|Ờ|Ớ|Ợ|Ở|Ỡ]'), 'O');
    replaceAll(RegExp(r'[Ù|Ú|Ụ|Ủ|Ũ|Ư|Ừ|Ứ|Ự|Ử|Ữ]'), 'U');
    replaceAll(RegExp(r'[Ỳ|Ý|Ỵ|Ỷ|Ỹ]'), 'Y');
    replaceAll(RegExp(r'[Đ]'), 'D');
    return this;
  }

  String? get urlImageServer {
    if (isNullOrEmpty) return null;
    return '${F.imagePrefix}$this';
  }

  String get titleCaseFromSnakeCase => split('_').map((str) => str.toSentenceCase).join(' ');

  String get toTitleCase => replaceAll(RegExp(' +'), ' ').split(' ').map((str) => str.toSentenceCase).join(' ');

  bool get isPdf => split('.').last == _pdfExtension;

  bool get isNetworkUri => startsWith('http');

  String? getFullPathImage() {
    if (this == '') return null;
    if (contains('http')) return this;
    return Uri.encodeFull("${F.apiUrl}/${startsWith("booking/files") ? "" : "cms/files/"}$this");
  }

  String maskPhoneNumber() {
    if (length >= 10) {
      return '${substring(0, 3)}****${substring(length - 3)}';
    } else {
      return this;
    }
  }
}

extension MacAddressFormatting on String {
  String? formatMacAddress() {
    final formattedMacAddress = replaceAll(RegExp(r'[^0-9A-Fa-f]'), '');

    if (formattedMacAddress.length != 12) {
      return null;
    }

    return List.generate(6, (index) => formattedMacAddress.substring(2 * index, 2 * index + 2)).join(':');
  }

  RegExp toRegExp() => RegExp(this);
}

extension DateFormatExtension on String {
  String toFormattedDate({DateTimeType type = DateTimeType.date}) {
    try {
      final dateTime = DateTime.parse(this);
      return DateFormat(type.dateFormat).format(dateTime);
    } catch (e) {
      return this;
    }
  }

  String toFormattedDateTime({DateTimeType type = DateTimeType.dateFull}) {
    try {
      final dateTime = DateTime.parse(this);
      return DateFormat(type.dateFormat).format(dateTime);
    } catch (e) {
      return this;
    }
  }

  String toFormattedVietNameDateTime({DateTimeType type = DateTimeType.dateFullVietNameStyle}) {
    try {
      final dateTime = DateTime.parse(this);
      return DateFormat(type.dateFormat).format(dateTime);
    } catch (e) {
      return this;
    }
  }
}
