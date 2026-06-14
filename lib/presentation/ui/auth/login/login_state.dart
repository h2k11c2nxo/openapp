import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/logger/logger.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
part 'login_state.freezed.dart';

@freezed
sealed class LoginState with _$LoginState implements BaseState {
  LoginState._();
  factory LoginState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default('') String phone,
    @Default('') String password,
  }) = _LoginState;

  bool get isActive {
    return phone.isNotEmpty &&
        password.isNotEmpty &&
        !(Validator.phoneValidate(phone) != null && Validator.phoneValidate(phone)!.isNotEmpty);
  }
}
