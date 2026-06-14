class RegisterRequestEntity {
  final String? areaCode;
  final String? fullName;
  final String? otp;
  final String? password;
  final String? phoneNumber;
  final String? province;
  final String? referralCode;

  const RegisterRequestEntity({
    this.areaCode,
    this.fullName,
    this.otp,
    this.password,
    this.phoneNumber,
    this.province,
    this.referralCode,
  });

  RegisterRequestEntity copyWith({
    String? areaCode,
    String? fullName,
    String? otp,
    String? password,
    String? phoneNumber,
    String? province,
    String? referralCode,
  }) {
    return RegisterRequestEntity(
      areaCode: areaCode ?? this.areaCode,
      fullName: fullName ?? this.fullName,
      otp: otp ?? this.otp,
      password: password ?? this.password,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      province: province ?? this.province,
      referralCode: referralCode ?? this.referralCode,
    );
  }
}
