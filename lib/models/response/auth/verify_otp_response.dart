import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/verify_otp_entity.dart';
part 'verify_otp_response.g.dart';

@JsonSerializable(createToJson: false)
class VerifyOtpResponse
    with EntityConvertible<VerifyOtpResponse, VerifyOtpEntity> {
  final String? message;
  final int? expireTime;
  final String? code;
  VerifyOtpResponse({this.message, this.expireTime, this.code});

  @override
  VerifyOtpEntity toEntity() {
    return VerifyOtpEntity(
      message: message,
      expireTime: expireTime,
      code: code,
    );
  }

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseFromJson(json);
}
