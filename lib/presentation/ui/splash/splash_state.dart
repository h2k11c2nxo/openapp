part of 'splash_view_model.dart';
@freezed
sealed class SplashState with _$SplashState implements BaseState {
  const factory SplashState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
  }) = _SplashState;
}