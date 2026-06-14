import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';

part 'otp_state.freezed.dart';
@freezed
sealed class OtpState with _$OtpState implements BaseState {
  OtpState._();
  factory OtpState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default('') String phoneNumber,
    @Default('') String areaCode,
    @Default('') String otpCode,
    @Default(true) canResendOtp,
    @Default(false) blockVerifyOtp,
    @Default(0) int resendOtpSeconds,
    @Default(0) int verifyOtpCount,
    OtpType? otpType,
  }) = _OtpState;
  bool get isOtpCodeValid => otpCode.length == 6;
  bool get isActive => isOtpCodeValid && !blockVerifyOtp;
}