import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/log_out_response_entity.dart';

part 'log_out_response.g.dart';

@JsonSerializable()
class LogOutResponse
    with EntityConvertible<LogOutResponse, LogOutResponseEntity> {
  final String? data;
  final String? message;

  const LogOutResponse({this.data, this.message});

  factory LogOutResponse.fromJson(Map<String, dynamic> json) =>
      _$LogOutResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LogOutResponseToJson(this);

  @override
  LogOutResponseEntity toEntity() {
    return LogOutResponseEntity(data: data, message: message);
  }
}
