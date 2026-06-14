import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/register_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/register_entity.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';
import 'package:mp_driverplus_app/repositories/config_repository.dart';
import 'confirm_register_state.dart';

@injectable
class ConfirmRegisterViewModel extends BaseViewModel<ConfirmRegisterState> {
  final AuthRepository _authRepository;
  final ConfigRepository _configRepository;
  ConfirmRegisterViewModel(this._authRepository, this._configRepository)
    : super(ConfirmRegisterState());

  void updateDisplayName(String displayName) {
    emit(state.copyWith(displayName: displayName));
  }

  void updatePassword(String password) {
    emit(state.copyWith(password: password));
  }

  void updateConfirmPassword(String confirmPassword) {
    emit(state.copyWith(confirmPassword: confirmPassword));
  }

  void updateReferralCode(String referralCode) {
    emit(state.copyWith(referralCode: referralCode));
  }

  void updateAcceptTerms(bool acceptTerms) {
    emit(state.copyWith(acceptTerms: acceptTerms));
  }

  void updateProvince(int? index) {
    if (index != null) {
      emit(state.copyWith(province: state.provinceList[index]));
    }
  }

  Future<RegisterEntity?> register({
    String? phone,
    String? areaCode,
    String? otp,
  }) async {
    return launch(() async {
      final request = RegisterRequestEntity(
        areaCode: areaCode,
        fullName: state.displayName,
        phoneNumber: phone,
        province: state.province?.name,
        referralCode: state.referralCode,
        password: state.password,
        otp: otp,
      );
      final result = await _authRepository.register(request);
      if (result?.data != null) {
        lockTimer();
      }
      return result;
    });
  }

  Future<void> getProvince() async {
    return launch(() async {
      final result = await _configRepository.getProvince();
      emit(state.copyWith(provinceList: result));
    });
  }

  void lockTimer() {
    emit(state.copyWith(lockTimer: true));
  }
}
