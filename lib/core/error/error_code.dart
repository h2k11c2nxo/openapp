import 'package:easy_localization/easy_localization.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_code.freezed.dart';

part 'error_code.g.dart';

@JsonEnum(alwaysCreate: true)
enum ErrorCode {
  @JsonValue('IAM_001')
  iam001,
  @JsonValue('IAM_002')
  iam002,
  @JsonValue('IAM_003')
  iam003,
  @JsonValue('IAM_004')
  iam004,
  @JsonValue('IAM_005')
  iam005,
  @JsonValue('IAM_006')
  iam006,
  @JsonValue('IAM_007')
  iam007,
  @JsonValue('IAM_008')
  iam008,
  @JsonValue('IAM_009')
  iam009,
  @JsonValue('IAM_010')
  iam010,
  @JsonValue('IAM_011')
  iam011,
  @JsonValue('IAM_012')
  iam012,
  @JsonValue('IAM_013')
  iam013,
  @JsonValue('IAM_014')
  iam014,
  @JsonValue('IAM_015')
  iam015,
  @JsonValue('IAM_016')
  iam016,
  @JsonValue('IAM_017')
  iam017,
  @JsonValue('IAM_018')
  iam018,
  @JsonValue('IAM_019')
  iam019,
  @JsonValue('IAM_020')
  iam020,
  @JsonValue('IAM_021')
  iam021,
  @JsonValue('IAM_022')
  iam022,
  @JsonValue('IAM_023')
  iam023,
  @JsonValue('IAM_024')
  iam024,
  @JsonValue('IAM_025')
  iam025,
  @JsonValue('IAM_027')
  iam027,
  @JsonValue('IAM_028')
  iam028,
  @JsonValue('IAM_029')
  iam029,
  @JsonValue('IAM_030')
  iam030,
  @JsonValue('IAM_031')
  iam031,
  @JsonValue('IAM_032')
  iam032,
  @JsonValue('IAM_033')
  iam033,
  @JsonValue('IAM_034')
  iam034,
  @JsonValue('IAM_035')
  iam035,
  @JsonValue('IAM_036')
  iam036,
  @JsonValue('IAM_046')
  iam046,
  @JsonValue('IAM_047')
  iam047,
  @JsonValue('IAM_048')
  iam048,
  @JsonValue('IAM_049')
  iam049,
  @JsonValue('IAM_050')
  iam050,
  @JsonValue('IAM_051')
  iam051,
  @JsonValue('IAM_052')
  iam052,
  @JsonValue('IAM_057')
  iam057,
  @JsonValue('IAM_061')
  iam061,
  @JsonValue('GF-001')
  cf001,
}

extension ErrorCodeExtension on ErrorCode {
  static ErrorCode? parseErrorCode(String? code) {
    if (code == null) return null;
    try {
      return $enumDecodeNullable(_$ErrorCodeEnumMap, code);
    } catch (_) {
      return null;
    }
  }

  bool equalsIgnoreCase(String? code) {
    return translationKey.toLowerCase() == (code ?? '').toLowerCase();
  }

  String get translationKey {
    switch (this) {
      case ErrorCode.iam001:
        return 'iam_001';
      case ErrorCode.iam002:
        return 'iam_002';
      case ErrorCode.iam003:
        return 'iam_003';
      case ErrorCode.iam004:
        return 'iam_004';
      case ErrorCode.iam005:
        return 'iam_005';
      case ErrorCode.iam006:
        return 'iam_006';
      case ErrorCode.iam007:
        return 'iam_007';
      case ErrorCode.iam008:
        return 'iam_008';
      case ErrorCode.iam009:
        return 'iam_009';
      case ErrorCode.iam010:
        return 'iam_010';
      case ErrorCode.iam011:
        return 'iam_011';
      case ErrorCode.iam012:
        return 'iam_012';
      case ErrorCode.iam013:
        return 'iam_013';
      case ErrorCode.iam014:
        return 'iam_014';
      case ErrorCode.iam015:
        return 'iam_015';
      case ErrorCode.iam016:
        return 'iam_016';
      case ErrorCode.iam017:
        return 'iam_017';
      case ErrorCode.iam018:
        return 'iam_018';
      case ErrorCode.iam019:
        return 'iam_019';
      case ErrorCode.iam020:
        return 'iam_020';
      case ErrorCode.iam021:
        return 'iam_021';
      case ErrorCode.iam022:
        return 'iam_022';
      case ErrorCode.iam023:
        return 'iam_023';
      case ErrorCode.iam024:
        return 'iam_024';
      case ErrorCode.iam025:
        return 'iam_025';
      case ErrorCode.iam027:
        return 'iam_027';
      case ErrorCode.iam028:
        return 'iam_028';
      case ErrorCode.iam029:
        return 'iam_029';
      case ErrorCode.iam030:
        return 'iam_030';
      case ErrorCode.iam031:
        return 'iam_031';
      case ErrorCode.iam032:
        return 'iam_032';
      case ErrorCode.iam033:
        return 'iam_033';
      case ErrorCode.iam034:
        return 'iam_034';
      case ErrorCode.iam035:
        return 'iam_035';
      case ErrorCode.iam036:
        return 'iam_036';
      case ErrorCode.iam046:
        return 'iam_046';
      case ErrorCode.iam047:
        return 'iam_047';
      case ErrorCode.iam048:
        return 'iam_048';
      case ErrorCode.iam049:
        return 'iam_049';
      case ErrorCode.iam050:
        return 'iam_050';
      case ErrorCode.iam051:
        return 'iam_051';
      case ErrorCode.iam052:
        return 'iam_052';
      case ErrorCode.iam057:
        return 'iam_057';
      case ErrorCode.iam061:
        return 'iam_061';
      case ErrorCode.cf001:
        return 'cf_001';
    }
  }

  String? get titleTranslationKey {
    switch (this) {
      case ErrorCode.iam011:
        return 'iam_011_title';
      case ErrorCode.iam019:
        return 'iam_019_title';
      case ErrorCode.iam027:
        return 'iam_027_title';
      case ErrorCode.iam028:
        return 'iam_028_title';
      case ErrorCode.iam029:
        return 'iam_029_title';
      case ErrorCode.iam030:
        return 'iam_030_title';
      case ErrorCode.iam034:
        return 'iam_034_title';
      case ErrorCode.iam057:
        return 'iam_057_title';
      case ErrorCode.iam061:
        return 'iam_061_title';
      default:
        return null;
    }
  }

  String tr({Map<String, String>? namedArgs}) => translationKey.tr(namedArgs: namedArgs);

  String? titleTr({Map<String, String>? namedArgs}) => titleTranslationKey?.tr(namedArgs: namedArgs);
}

@freezed
sealed class ErrorResponse with _$ErrorResponse {
  const factory ErrorResponse({@JsonKey(name: 'code') required ErrorCode code, String? message}) = _ErrorResponse;

  factory ErrorResponse.fromJson(Map<String, dynamic> json) => _$ErrorResponseFromJson(json);
}
