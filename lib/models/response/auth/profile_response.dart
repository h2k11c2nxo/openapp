import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mapper/entity_convertible.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/profile_entity.dart';

part 'profile_response.g.dart';

@JsonSerializable()
class ProfileResponse with EntityConvertible<ProfileResponse, ProfileEntity> {
  final String? fullName;
  final String? province;
  final String? referralCode;
  final String? sub;

  const ProfileResponse({
    this.fullName,
    this.province,
    this.referralCode,
    this.sub,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileResponseToJson(this);

  @override
  ProfileEntity toEntity() {
    return ProfileEntity(
      fullName: fullName,
      province: province,
      referralCode: referralCode,
      sub: sub,
    );
  }
}
