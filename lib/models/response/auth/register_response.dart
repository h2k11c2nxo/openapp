import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/register_entity.dart';
part 'register_response.g.dart';

@JsonSerializable(createToJson: false)
class RegisterResponse
    with EntityConvertible<RegisterResponse, RegisterEntity> {
  final String? message;
  final String? data;

  RegisterResponse({this.message, this.data});

  factory RegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseFromJson(json);

  @override
  RegisterEntity toEntity() {
    return RegisterEntity(message: message, data: data);
  }
}
