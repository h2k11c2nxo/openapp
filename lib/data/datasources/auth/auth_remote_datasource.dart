import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/core/services/graphql_service/sso_graphql.dart';
import 'package:mp_driverplus_app/data/graphql_documents/auth_document.dart';
import 'package:mp_driverplus_app/data/graphql_documents/profile_document.dart';
import 'package:mp_driverplus_app/models/request/auth/forgot_change_password_request.dart';
import 'package:mp_driverplus_app/models/request/auth/login_request.dart';
import 'package:mp_driverplus_app/models/request/auth/register_request.dart';
import 'package:mp_driverplus_app/models/request/auth/verify_otp_request.dart';
import 'package:mp_driverplus_app/models/response/auth/delete_account_response.dart';
import 'package:mp_driverplus_app/models/response/auth/forgot_change_password_response.dart';
import 'package:mp_driverplus_app/models/response/auth/log_out_response.dart';
import 'package:mp_driverplus_app/models/response/auth/login_response.dart';
import 'package:mp_driverplus_app/models/response/auth/profile_response.dart';
import 'package:mp_driverplus_app/models/response/auth/register_response.dart';
import 'package:mp_driverplus_app/models/response/auth/verify_otp_response.dart';
import 'package:mp_driverplus_app/data/models/response/base/base_data_response.dart';
import 'package:mp_driverplus_app/data/graphql_documents/auth_document.dart';
import 'package:mp_driverplus_app/models/request/auth/otp_request.dart';
import 'package:mp_driverplus_app/models/response/auth/otp_response.dart';

@LazySingleton()
class AuthRemoteDataSource {
  final SsoGraphql ssoGraphql;
  const AuthRemoteDataSource(this.ssoGraphql);
  Future<OtpResponse?> sendOtp(OtpRequest otpRequest) async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.sendOtp),
      variables: {"input": otpRequest.toJson()},
      rootField: 'sendOtp',
      fromJson:(js)=> BaseDataResponse<OtpResponse>.fromJson(js, (e) => OtpResponse.fromJson(e as Map<String, dynamic>)),
    );
    return result.data;
  }

  Future<LoginResponse?> login(LoginRequest request) async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.login),
      variables: {"input": request.toJson()},
      rootField: Constants.login,
      fromJson: (js) =>
          BaseDataResponse<LoginResponse>.fromJson(js, (e) => LoginResponse.fromJson(e as Map<String, dynamic>)),
    );
    return result.data;
  }

  Future<LogOutResponse?> logout() async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.logout),
      variables: {},
      rootField: Constants.logout,
      fromJson: (js) =>
          BaseDataResponse<LogOutResponse>.fromJson(js, (e) => LogOutResponse.fromJson(e as Map<String, dynamic>)),
    );
    return result.data;
  }

  Future<VerifyOtpResponse?> verifyOtp(VerifyOtpRequest request) async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.verifyOtp),
      variables: {"input": request.toJson()},
      rootField: 'verifyOtp',
      fromJson:(js)=> BaseDataResponse<VerifyOtpResponse>.fromJson(js, (e) => VerifyOtpResponse.fromJson(e as Map<String, dynamic>)),
    );
    return result.data;
  }

  Future<RegisterResponse?> register(RegisterRequest request) async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.register),
      variables: {"input": request.toJson()},
      rootField: 'register',
      fromJson: (js) =>
          BaseDataResponse<RegisterResponse>.fromJson(js, (e) => RegisterResponse.fromJson(e as Map<String, dynamic>)),
    );
    return result.data;
  }

  Future<DeleteAccountResponse?> deleteAccount() async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.deleteUser),
      variables: {},
      rootField: Constants.deleteAccount,
      fromJson: (js) => BaseDataResponse<DeleteAccountResponse>.fromJson(
        js,
        (e) => DeleteAccountResponse.fromJson(e as Map<String, dynamic>),
      ),
    );
    return result.data;
  }

  Future<ProfileResponse?> getProfile() async {
    final result = await ssoGraphql.mutate(
      document: gql(ProfileDocument.getProfile),
      variables: {},
      rootField: Constants.profile,
      fromJson: (js) => BaseDataResponse<ProfileResponse>.fromJson(
        js,
        (e) => ProfileResponse.fromJson(e as Map<String, dynamic>),
      ),
    );
    return result.data;
  }

  Future<ForgotChangePasswordResponse?> forgotPassword(ForgotChangePasswordRequest forgotPasswordRequest) async {
    final result = await ssoGraphql.mutate(
      document: gql(AuthDocument.forgotPassword),
      variables: {"input": forgotPasswordRequest.toJson()},
      rootField: "forgotPassword",
      fromJson: (js) => BaseDataResponse<ForgotChangePasswordResponse>.fromJson(
        js,
            (e) => ForgotChangePasswordResponse.fromJson(e as Map<String, dynamic>),
      ),
    );
    return result.data;
  }
}
