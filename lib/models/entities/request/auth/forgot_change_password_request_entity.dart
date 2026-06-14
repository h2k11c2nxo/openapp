class ForgotChangePasswordRequestEntity {
  final String? areaCode;
  final String? phoneNumber;
  final String? otp;
  final String? password;

  const ForgotChangePasswordRequestEntity({
    this.areaCode,
    this.phoneNumber,
    this.otp,
    this.password,
  });
}
