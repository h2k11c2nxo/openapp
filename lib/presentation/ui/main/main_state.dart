part of 'main_view_model.dart';

@freezed
sealed class MainState with _$MainState implements BaseState {
  MainState._();
  factory MainState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default(0) selectedIndex,
  }) = _MainState;
}
