import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/config/province_entity.dart';
part 'province_response.g.dart';

@JsonSerializable(createToJson: false)
class ProvinceResponse
    with EntityConvertible<ProvinceResponse, ProvinceEntity> {
  final int? id;
  final String? name;
  ProvinceResponse({this.id, this.name});
  @override
  ProvinceEntity toEntity() {
    return ProvinceEntity(id: id, name: name);
  }

  factory ProvinceResponse.fromJson(Map<String, dynamic> json) =>
      _$ProvinceResponseFromJson(json);
}
