import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/enums/auth_status.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_state.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';
import 'package:mp_driverplus_app/repositories/onboarding_repository.dart';

@LazySingleton()
class AppViewModel extends BaseViewModel<AppState> {
  final OnboardingRepository _onboardingRepository;
  final AuthRepository _authRepository;
  AppViewModel(this._onboardingRepository, this._authRepository)
    : super(const AppState());
  Future<void> openApp() async {
    final isLoggedIn = await _authRepository.checkLogin();
    final onboardingCompleted = _onboardingRepository.getOnboardingCompleted();
    Future.delayed(const Duration(milliseconds: 3500), () async {
      if (isLoggedIn) {
        emit(state.copyWith(authStatus: AuthStatus.authenticated));
        return;
      } else if (!isLoggedIn && !onboardingCompleted) {
        emit(state.copyWith(authStatus: AuthStatus.onboarding));
        return;
      }
      emit(state.copyWith(authStatus: AuthStatus.unauthenticated));
    });
  }

  void onLoggedIn() {
    emit(state.copyWith(authStatus: AuthStatus.authenticated));
  }

  Future<void> logout({String? errorMessage}) async {
    emit(state.copyWith(authStatus: AuthStatus.unknown));
    emit(state.copyWith(authStatus: AuthStatus.unauthenticated));
  }
}
