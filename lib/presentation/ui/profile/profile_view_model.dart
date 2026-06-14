import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/profile_entity.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_view_model.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';

part 'profile_state.dart';
part 'profile_view_model.freezed.dart';

@Injectable()
class ProfileViewModel extends BaseViewModel<ProfileState> {
  ProfileViewModel(this._appViewModel, this._authRepository)
    : super(ProfileState());
  final AppViewModel _appViewModel;
  final AuthRepository _authRepository;

  Future<void> logout() async {
    return launch(() async {
      await _authRepository.logout();
      _appViewModel.logout();
    });
  }
}
