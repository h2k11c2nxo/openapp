import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/otp_entity.dart';
part 'otp_response.g.dart';

@JsonSerializable(createToJson: false)
class OtpResponse with EntityConvertible<OtpResponse, OtpEntity> {
  final String? message;
  final int? retryTime;
  final String? code;
  OtpResponse({this.message, this.retryTime, this.code});

  @override
  OtpEntity toEntity() {
    return OtpEntity(message: message, retryTime: retryTime, code: code);
  }

  factory OtpResponse.fromJson(Map<String, dynamic> json) =>
      _$OtpResponseFromJson(json);
}
