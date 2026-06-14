import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/login_request_entity.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_view_model.dart';
import 'login_state.dart';

@injectable
class LoginViewModel extends BaseViewModel<LoginState> {
  LoginViewModel(this._authRepository, this._appViewModel)
    : super(LoginState());
  final AuthRepository _authRepository;
  final AppViewModel _appViewModel;

  void onChangedPhone(String? value) {
    emit(state.copyWith(phone: value ?? ''));
  }

  void onChangedPassword(String? value) {
    emit(state.copyWith(password: value ?? ''));
  }

  Future<void> login() {
    return launch(() async {
      final loginEntity = LoginRequestEntity(
        phoneNumber: state.phone,
        password: state.password,
        areaCode: '84',
      );
      await _authRepository.login(loginEntity);
      _appViewModel.onLoggedIn();
    });
  }
}
