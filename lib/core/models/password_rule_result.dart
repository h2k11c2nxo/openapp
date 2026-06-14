class PasswordRuleResult {
  final bool lengthValid;
  final bool hasUpperLowerNumber;
  final bool hasSpecialChar;

  PasswordRuleResult({
    required this.lengthValid,
    required this.hasUpperLowerNumber,
    required this.hasSpecialChar,
  });

  bool get isValid =>
      lengthValid && hasUpperLowerNumber && hasSpecialChar;
}
