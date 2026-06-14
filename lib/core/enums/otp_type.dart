import 'package:freezed_annotation/freezed_annotation.dart';

enum OtpType{
  @JsonValue('register')
  register,
  @JsonValue('forgot_password')
  forgotPassword,
}