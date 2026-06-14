import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/forgot_change_password_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/forgot_change_password_entity.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_change_password/forgot_change_password_state.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';

@injectable
class ForgotChangePasswordViewModel
    extends BaseViewModel<ForgotChangePasswordState> {
  final AuthRepository _authRepository;
  ForgotChangePasswordViewModel(this._authRepository)
    : super(ForgotChangePasswordState());
  void onChangedPassword(String password) {
    emit(state.copyWith(password: password));
  }

  void onChangedConfirmPassword(String confirmPassword) {
    emit(state.copyWith(rePassword: confirmPassword));
  }

  Future<ForgotChangePasswordEntity?> onTapContinue({
    String? areaCode,
    String? phone,
    String? otp,
  }) async {
    return launch(() async {
      final request = ForgotChangePasswordRequestEntity(
        areaCode: areaCode,
        phoneNumber: phone,
        password: state.password,
        otp: otp,
      );
      final result = await _authRepository.forgotPassword(request);
      if (result != null) {
        emit(state.copyWith(blockTimer: true));
      }
      return result;
    });
  }
}
