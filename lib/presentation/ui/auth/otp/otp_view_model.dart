import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/enums/app_message_type.dart';
import 'package:mp_driverplus_app/core/enums/otp_type.dart';
import 'package:mp_driverplus_app/core/events/global_event.dart';
import 'package:mp_driverplus_app/core/models/core_message.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/verify_otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/verify_otp_entity.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/otp/otp_state.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';

@Injectable()
class OtpViewModel extends BaseViewModel<OtpState> {
  final AuthRepository _authRepository;
  final GlobalEvent _globalEvent;
  OtpViewModel(this._authRepository, this._globalEvent) : super(OtpState());

  Timer? _resendOtpTimer;
  DateTime? _resendExpiredAt;

  @override
  Future<void> close() {
    _resendOtpTimer?.cancel();
    return super.close();
  }

  Future<void> syncData(
    String phoneNumber,
    String areaCode,
    OtpType type,
  ) async {
    emit(
      state.copyWith(
        phoneNumber: phoneNumber,
        areaCode: areaCode,
        otpType: type,
      ),
    );
  }

  void onResume() {
    _tick();
  }

  void startResendOtpTimer(int seconds) {
    _resendExpiredAt = DateTime.now().add(Duration(seconds: seconds));

    _resendOtpTimer?.cancel();
    _resendOtpTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _tick(),
    );

    emit(state.copyWith(canResendOtp: false));
    _tick();
  }

  void _tick() {
    if (_resendExpiredAt == null) return;

    final remaining = _resendExpiredAt!.difference(DateTime.now()).inSeconds;

    if (remaining <= 0) {
      _resendOtpTimer?.cancel();
      _resendExpiredAt = null;

      emit(state.copyWith(resendOtpSeconds: 0, canResendOtp: true));
    } else {
      emit(state.copyWith(resendOtpSeconds: remaining, canResendOtp: false));
    }
  }

  Future<void> sendOtp({bool showMessage = false}) async {
    return await launch(() async {
      final request = OtpRequestEntity(
        phoneNumber: state.phoneNumber,
        areaCode: state.areaCode,
        type: state.otpType ?? OtpType.register,
      );

      final result = await _authRepository.sendOtp(request);
      final retryTime = result?.retryTime ?? 0;

      if (retryTime > 0) {
        startResendOtpTimer(retryTime);
        if (showMessage) {
          _globalEvent.onMessageReceived(
            CoreMessage(
              "Thông báo",
              "Mã OTP mới đã được gửi lại.",
              messageType: AppMessageType.success,
            ),
          );
        }
      } else {
        emit(state.copyWith(resendOtpSeconds: 0, canResendOtp: true));
      }
    });
  }

  void onChangedOtpCode(String? value) {
    emit(state.copyWith(otpCode: value ?? ''));
  }

  Future<void> blockVerifyOtp() async {
    emit(state.copyWith(blockVerifyOtp: true));
  }

  Future<VerifyOtpEntity?> verifyOtp() async {
    return await launch(() async {
      final request = VerifyOtpRequestEntity(
        phoneNumber: state.phoneNumber,
        areaCode: state.areaCode,
        otp: state.otpCode,
      );
      final result = await _authRepository.verifyOtp(request);
      return result;
    });
  }
}
