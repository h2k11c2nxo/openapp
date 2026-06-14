import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/forgot_change_password_request_entity.dart';

part 'forgot_change_password_request.g.dart';

@JsonSerializable(createFactory: false)
class ForgotChangePasswordRequest
    with
        EntityConvertible<
          ForgotChangePasswordRequest,
          ForgotChangePasswordRequestEntity
        > {
  final String? areaCode;
  final String? phoneNumber;
  final String? otp;
  final String? password;

  ForgotChangePasswordRequest({
    this.areaCode,
    this.phoneNumber,
    this.otp,
    this.password,
  });

  @override
  ForgotChangePasswordRequest fromEntity(
    ForgotChangePasswordRequestEntity entity,
  ) {
    return ForgotChangePasswordRequest(
      areaCode: entity.areaCode,
      phoneNumber: entity.phoneNumber,
      otp: entity.otp,
      password: entity.password,
    );
  }

  Map<String, dynamic> toJson() => _$ForgotChangePasswordRequestToJson(this);
}
