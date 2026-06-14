import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/profile_entity.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_view_model.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';

part 'personal_profile_state.dart';
part 'personal_profile_view_model.freezed.dart';

@Injectable()
class PersonalProfileViewModel extends BaseViewModel<PersonalProfileState> {
  PersonalProfileViewModel(this._authRepository, this._appViewModel)
    : super(PersonalProfileState());
  final AuthRepository _authRepository;
  final AppViewModel _appViewModel;

  Future<void> deleteAccount() {
    return launch(() async {
      await _authRepository.deleteAccount();
    });
  }

  void logOut() {
    _appViewModel.logout();
  }

  @override
  Future<void> initData() async {
    await getProfile();
  }

  Future<void> getProfile() {
    return launch(() async {
      final result = await _authRepository.getProfile();
      emit(state.copyWith(profile: result));
    });
  }
}
