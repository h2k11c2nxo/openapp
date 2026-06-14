part of 'profile_view_model.dart';

@freezed
sealed class ProfileState with _$ProfileState implements BaseState {
  ProfileState._();
  factory ProfileState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    ProfileEntity? profile,
  }) = _ProfileState;
}
