import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/delete_account_entity.dart';

part 'delete_account_response.g.dart';

@JsonSerializable()
class DeleteAccountResponse
    with EntityConvertible<DeleteAccountResponse, DeleteAccountEntity> {
  final String? data;
  final String? message;

  const DeleteAccountResponse({this.data, this.message});

  factory DeleteAccountResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteAccountResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteAccountResponseToJson(this);

  @override
  DeleteAccountEntity toEntity() {
    return DeleteAccountEntity(data: data, message: message);
  }
}
