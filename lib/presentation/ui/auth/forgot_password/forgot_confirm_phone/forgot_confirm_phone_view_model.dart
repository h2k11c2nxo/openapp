import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/otp_entity.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/forgot_password/forgot_confirm_phone/forgot_confirm_phone_state.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';

@injectable
class ForgotConfirmPhoneViewModel
    extends BaseViewModel<ForgotConfirmPhoneState> {
  final AuthRepository _authRepository;
  ForgotConfirmPhoneViewModel(this._authRepository)
    : super(ForgotConfirmPhoneState());
  void onChangePhoneNumber(String phoneNumber) {
    emit(state.copyWith(phoneNumber: phoneNumber));
  }

  Future<OtpEntity?> sendOtp({bool showMessage = false}) async {
    return await launch(() async {
      final request = OtpRequestEntity(
        phoneNumber: state.phoneNumber,
        areaCode: state.countryCode,
        type: OtpType.forgotPassword,
      );

      final result = await _authRepository.sendOtp(request);
      return result;
    });
  }
}
