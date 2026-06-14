import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
part 'confirm_phone_state.freezed.dart';
@freezed
sealed class ConfirmPhoneState with _$ConfirmPhoneState implements BaseState {
  const ConfirmPhoneState._();
  factory ConfirmPhoneState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default('') String phoneNumber,
    @Default("84") String countryCode,
  }) = _ConfirmPhoneState;
  bool get activeButton => Validator.phoneValidate(phoneNumber) == null;
}
