import 'package:mp_driverplus_app/core/enums/otp_type.dart';

class OtpRequestEntity {
  final String phoneNumber;
  final String areaCode;
  final OtpType type;
  OtpRequestEntity({
    required this.type,
    required this.phoneNumber,
    required this.areaCode,
  });
}
