import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/otp_entity.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';
import 'confirm_phone_state.dart';

@injectable
class ConfirmPhoneViewModel extends BaseViewModel<ConfirmPhoneState> {
  final AuthRepository _authRepository;
  ConfirmPhoneViewModel(this._authRepository) : super(ConfirmPhoneState());
  void onChangePhoneNumber(String phoneNumber) {
    emit(state.copyWith(phoneNumber: phoneNumber));
  }

  Future<OtpEntity?> sendOtp({bool showMessage = false}) async {
    return await launch(() async {
      final request = OtpRequestEntity(
        phoneNumber: state.phoneNumber,
        areaCode: state.countryCode,
        type: OtpType.register,
      );

      final result = await _authRepository.sendOtp(request);
      return result;
    });
  }
}
