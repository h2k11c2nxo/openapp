import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/register_request_entity.dart';

part 'register_request.g.dart';

@JsonSerializable(createFactory: false)
class RegisterRequest
    with EntityConvertible<RegisterRequest, RegisterRequestEntity> {
  final String? areaCode;
  final String? fullName;
  final String? phoneNumber;
  final String? province;
  final String? referralCode;
  final String? password;
  final String? otp;

  RegisterRequest({
    this.areaCode,
    this.fullName,
    this.phoneNumber,
    this.province,
    this.referralCode,
    this.password,
    this.otp,
  });

  @override
  RegisterRequest fromEntity(RegisterRequestEntity entity) {
    return RegisterRequest(
      areaCode: entity.areaCode,
      fullName: entity.fullName,
      phoneNumber: entity.phoneNumber,
      province: entity.province,
      referralCode: entity.referralCode,
      password: entity.password,
      otp: entity.otp,
    );
  }

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}
