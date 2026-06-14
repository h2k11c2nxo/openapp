import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/models/password_rule_result.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/models/entities/response/config/province_entity.dart';
part 'confirm_register_state.freezed.dart';

@freezed
sealed class ConfirmRegisterState with _$ConfirmRegisterState implements BaseState {
  ConfirmRegisterState._();
  factory ConfirmRegisterState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default("") String displayName,
    @Default("") String password,
    @Default("") String confirmPassword,
    @Default("") String referralCode,
    @Default(false) bool acceptTerms,
    @Default(false) bool lockTimer,
    ProvinceEntity? province,
    @Default([]) List<ProvinceEntity> provinceList,
  }) = _ConfirmRegisterState;
  PasswordRuleResult get passwordRuleResult => Validator.checkPassword(password);

  bool get activeButton =>
      province != null &&
      confirmPassword.isNotEmpty &&
      Validator.confirmPassword(password, confirmPassword) == null &&
      passwordRuleResult.hasSpecialChar &&
      passwordRuleResult.hasUpperLowerNumber &&
      passwordRuleResult.lengthValid &&
      displayName.isNotEmpty &&
      acceptTerms;
}
