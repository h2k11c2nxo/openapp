import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/auth_entity.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse with EntityConvertible<LoginResponse, AuthEntity> {
  final String? idToken;
  final String? accessToken;
  final String? refreshToken;
  final String? firstLoginChallenge;
  final int? expiresIn;
  final String? tokenType;

  const LoginResponse({
    this.idToken,
    this.accessToken,
    this.refreshToken,
    this.firstLoginChallenge,
    this.expiresIn,
    this.tokenType,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);

  @override
  AuthEntity toEntity() {
    return AuthEntity(
      idToken: idToken,
      accessToken: accessToken,
      refreshToken: refreshToken,
      firstLoginChallenge: firstLoginChallenge,
      expiresIn: expiresIn,
      tokenType: tokenType,
    );
  }
}
