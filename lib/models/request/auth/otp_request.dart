import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/otp_request_entity.dart';
part 'otp_request.g.dart';

@JsonSerializable(createFactory: false)
class OtpRequest with EntityConvertible<OtpRequest, OtpRequestEntity> {
  final String? phoneNumber;
  final String? areaCode;
  final OtpType? type;
  OtpRequest({this.phoneNumber, this.areaCode, this.type});

  @override
  OtpRequest fromEntity(OtpRequestEntity entity) {
    return OtpRequest(
      phoneNumber: entity.phoneNumber,
      areaCode: entity.areaCode,
      type: entity.type,
    );
  }

  Map<String, dynamic> toJson() => _$OtpRequestToJson(this);
}
