import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/enums/auth_status.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';

part 'app_state.freezed.dart';

@freezed
sealed class AppState  with _$AppState implements BaseState{
  const AppState._();
  const factory AppState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default(AuthStatus.unknown) authStatus,
  }) = _AppState;
}
