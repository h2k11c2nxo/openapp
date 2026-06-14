import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/data/datasources/auth/auth_local_datasource.dart';
import 'package:mp_driverplus_app/data/datasources/auth/auth_remote_datasource.dart';
import 'package:mp_driverplus_app/models/request/auth/forgot_change_password_request.dart';
import 'package:mp_driverplus_app/models/request/auth/login_request.dart';
import 'package:mp_driverplus_app/models/request/auth/register_request.dart';
import 'package:mp_driverplus_app/models/request/auth/verify_otp_request.dart';
import 'package:mp_driverplus_app/models/request/auth/otp_request.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/forgot_change_password_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/login_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/register_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/request/auth/verify_otp_request_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/auth_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/delete_account_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/forgot_change_password_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/log_out_response_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/otp_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/register_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/verify_otp_entity.dart';
import 'package:mp_driverplus_app/models/entities/response/auth/profile_entity.dart';
import 'package:mp_driverplus_app/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDataSource _dataSource;
  final AuthLocalDatasource _authLocalDatasource;

  AuthRepositoryImpl(this._dataSource, this._authLocalDatasource);

  @override
  Future<AuthEntity?> login(LoginRequestEntity request) async {
    final loginRequest = LoginRequest().fromEntity(request);
    final result = await _dataSource.login(loginRequest);
    final entity = result?.toEntity();
    _authLocalDatasource.saveDualToken(
      accessToken: entity?.accessToken,
      refreshToken: entity?.refreshToken,
    );
    _dataSource.ssoGraphql.resetClient();
    return entity;
  }

  @override
  Future<LogOutResponseEntity?> logout() async {
    final result = await _dataSource.logout();
    return result?.toEntity();
  }

  @override
  Future<OtpEntity?> sendOtp(OtpRequestEntity request) async {
    final otpRequest = OtpRequest().fromEntity(request);
    final result = await _dataSource.sendOtp(otpRequest);
    return result?.toEntity();
  }

  @override
  Future<DeleteAccountEntity?> deleteAccount() async {
    final result = await _dataSource.deleteAccount();
    return result?.toEntity();
  }

  @override
  Future<RegisterEntity?> register(RegisterRequestEntity request) async {
    final registerRequest = RegisterRequest().fromEntity(request);
    final result = await _dataSource.register(registerRequest);
    return result?.toEntity();
  }

  @override
  Future<VerifyOtpEntity?> verifyOtp(VerifyOtpRequestEntity request) async {
    final otpRequest = VerifyOtpRequest().fromEntity(request);
    final result = await _dataSource.verifyOtp(otpRequest);
    return result?.toEntity();
  }

  @override
  Future<ForgotChangePasswordEntity?> forgotPassword(
    ForgotChangePasswordRequestEntity request,
  ) async {
    final forgotPasswordRequest = ForgotChangePasswordRequest().fromEntity(
      request,
    );
    final result = await _dataSource.forgotPassword(forgotPasswordRequest);
    return result?.toEntity();
  }

  @override
  Future<ProfileEntity?> getProfile() async {
    final result = await _dataSource.getProfile();
    return result?.toEntity();
  }

  @override
  Future<bool> checkLogin() {
    return _authLocalDatasource.checkLogin();
  }
}
