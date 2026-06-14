class AuthEntity {
  final String? idToken;
  final String? accessToken;
  final String? refreshToken;
  final String? firstLoginChallenge;
  final int? expiresIn;
  final String? tokenType;

  const AuthEntity({
    this.idToken,
    this.accessToken,
    this.refreshToken,
    this.firstLoginChallenge,
    this.expiresIn,
    this.tokenType,
  });
}
