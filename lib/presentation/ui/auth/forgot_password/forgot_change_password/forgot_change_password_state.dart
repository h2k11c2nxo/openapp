import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/models/password_rule_result.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
part 'forgot_change_password_state.freezed.dart';

@freezed
sealed class ForgotChangePasswordState with _$ForgotChangePasswordState implements BaseState {
  const ForgotChangePasswordState._();
  factory ForgotChangePasswordState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default('') String password,
    @Default('') String rePassword,
    @Default(false) blockTimer,
  }) = _ForgotChangePasswordState;
  PasswordRuleResult get passwordRuleResult => Validator.checkPassword(password);
  bool get activeButton =>
      rePassword.isNotEmpty&&
      Validator.confirmPassword(password, rePassword) == null &&
      passwordRuleResult.hasSpecialChar &&
      passwordRuleResult.hasUpperLowerNumber &&
      passwordRuleResult.lengthValid;
}
