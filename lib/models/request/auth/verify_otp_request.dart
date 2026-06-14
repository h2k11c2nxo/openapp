import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/verify_otp_request_entity.dart';
part 'verify_otp_request.g.dart';

@JsonSerializable(createFactory: false)
class VerifyOtpRequest
    with EntityConvertible<VerifyOtpRequest, VerifyOtpRequestEntity> {
  final String? phoneNumber;
  final String? otp;
  final String? areaCode;
  VerifyOtpRequest({this.phoneNumber, this.areaCode, this.otp});
  @override
  VerifyOtpRequest fromEntity(VerifyOtpRequestEntity entity) {
    return VerifyOtpRequest(
      phoneNumber: entity.phoneNumber,
      areaCode: entity.areaCode,
      otp: entity.otp,
    );
  }

  Map<String, dynamic> toJson() => _$VerifyOtpRequestToJson(this);
}
