import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/forgot_change_password_entity.dart';
part 'forgot_change_password_response.g.dart';

@JsonSerializable(createToJson: false)
class ForgotChangePasswordResponse
    with
        EntityConvertible<
          ForgotChangePasswordResponse,
          ForgotChangePasswordEntity
        > {
  final String? message;
  final String? data;

  ForgotChangePasswordResponse({this.message, this.data});

  factory ForgotChangePasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ForgotChangePasswordResponseFromJson(json);

  @override
  ForgotChangePasswordEntity toEntity() {
    return ForgotChangePasswordEntity(message: message, data: data);
  }
}
