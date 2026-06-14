class BaseDocument {
  static String refreshToken = r'''
         mutation RefreshToken($input: RefreshTokenInput) {
              refreshToken(input: $input) {
                ... on RefreshTokenOutput {
                  data {
                    accessToken
                    idToken
                    expiresIn
                    refreshExpiresIn
                    refreshToken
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
}
