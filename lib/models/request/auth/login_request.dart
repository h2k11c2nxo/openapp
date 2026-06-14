import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/login_request_entity.dart';
part 'login_request.g.dart';

@JsonSerializable()
class LoginRequest with EntityConvertible<LoginRequest, LoginRequestEntity> {
  final String? phoneNumber;
  final String? password;
  final String? areaCode;

  LoginRequest({this.phoneNumber, this.password, this.areaCode});

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  @override
  LoginRequest fromEntity(LoginRequestEntity entity) {
    return LoginRequest(
      phoneNumber: entity.phoneNumber,
      password: entity.password,
      areaCode: entity.areaCode,
    );
  }
}
