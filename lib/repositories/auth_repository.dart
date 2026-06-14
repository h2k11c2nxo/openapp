import 'package:mp_driverplus_app/models/entities/request/auth/forgot_change_password_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/login_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/register_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/verify_otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/auth_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/forgot_change_password_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/otp_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/delete_account_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/log_out_response_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/register_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/verify_otp_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/profile_entity.dart';

abstract class AuthRepository {
  Future<OtpEntity?> sendOtp(OtpRequestEntity request);
  Future<VerifyOtpEntity?> verifyOtp(VerifyOtpRequestEntity request);
  Future<RegisterEntity?> register(RegisterRequestEntity request);
  Future<AuthEntity?> login(LoginRequestEntity request);
  Future<ForgotChangePasswordEntity?> forgotPassword(
    ForgotChangePasswordRequestEntity request,
  );
  Future<LogOutResponseEntity?> logout();
  Future<DeleteAccountEntity?> deleteAccount();
  Future<ProfileEntity?> getProfile();
  Future<bool> checkLogin();
}
