class ProfileDocument {
  static String getProfile = r'''
      query Profile {
          profile {
            ... on ProfileOutput {
              data {
                sub
                fullName
                province
                referralCode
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
