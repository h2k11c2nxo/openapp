class AuthDocument {
  /// AUTH
  static String login = r'''
        mutation Login($input: LoginInput) {
          login(input: $input) {
            ... on LoginOutput {
              data {
                accessToken
                expiresIn
                refreshExpiresIn
                refreshToken
                idToken
                tokenType
              }
              success
              message
              code
            }
            ... on ErrorResponse {
              id
              code
              message
              statusCode
              path
              details
              timestamp
            }
          }
        }
        ''';

  static String logout = r'''
            mutation Logout {
              logout {
                ... on LogoutOutput {
                  data {
                    message
                    data
                  }
                  success
                  message
                  code
                }
                ... on ErrorResponse {
                  id
                  code
                  message
                  statusCode
                  path
                  details
                  timestamp
                }
              }
            }
        ''';

  static String deleteUser = r'''
           mutation DeleteAccount {
            deleteAccount {
              ... on DeleteAccountOutput {
                data {
                  message
                  data
                }
                success
                message
                code
              }
              ... on ErrorResponse {
                id
                code
                message
                statusCode
                path
                details
                timestamp
              }
            }
          }
  ''';

  static String sendOtp = r'''
   mutation SendOtp($input: SendOtpInput) {
  sendOtp(input: $input) {
    ... on SendOtpOutput {
      data {
        message
        retryTime
      }
      success
      message
      code
      
    }
    ... on ErrorResponse {
      id
      code
      message
      statusCode
      path
      details
      timestamp
      
    }
  }
}''';

  static String verifyOtp = r'''
  mutation VerifyOtp($input: VerifyOtpInput) {
  verifyOtp(input: $input) {
    ... on VerifyOtpOutput {
      data {
        message
        expireTime
        code
      }
      success
      message
      code
    }
    ... on ErrorResponse {
      id
      code
      message
      statusCode
      path
      details
      timestamp
    }
  }
}
  ''';

  static String register = r'''
    mutation VerifyOtp($input: RegisterInput) {
        register(input: $input) {
          ... on RegisterOutput {
            data {
              message
        data
      }
      success
      message
      code
    }
    ... on ErrorResponse {
      id
      code
      message
      statusCode
      path
      details
      timestamp
    }
  }
}''';

  static String forgotPassword = r'''
  mutation ForgotPassword($input: ForgotPasswordInput) {
  forgotPassword(input: $input) {
    ... on ForgotPasswordOutput {
      data {
        message
        data
      }
      success
      message
      code
    }
    ... on ErrorResponse {
      id
      code
      message
      statusCode
      path
      details
      timestamp
    }
  }
}''';
}
