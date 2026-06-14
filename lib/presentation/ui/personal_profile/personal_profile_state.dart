part of 'personal_profile_view_model.dart';

@freezed
sealed class PersonalProfileState with _$PersonalProfileState implements BaseState {
  PersonalProfileState._();
  factory PersonalProfileState({
    @Default(PageStatus.initial) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    ProfileEntity? profile,
  }) = _PersonalProfileState;
}
