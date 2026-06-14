import 'package:mp_driverplus_app/core/models/password_rule_result.dart';

class Validator {
  Validator._();

  static String? confirmPassword(String? pass, String? confirm) {
    if (confirm?.isEmpty == true) return null;
    if (pass != confirm) return 'Mật khẩu không trùng khớp';
    return null;
  }

  static String? phoneValidate(String? value) {
    if (value == null || value.isEmpty || value.length < 10 || !value.startsWith('0')) {
      return 'Số điện thoại không hợp lệ';
    }

    return null;
  }
  static PasswordRuleResult checkPassword(String password) {
    final lengthValid = password.length >= 8 && password.length <= 20;

    final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
    final hasLower = RegExp(r'[a-z]').hasMatch(password);
    final hasNumber = RegExp(r'\d').hasMatch(password);

    final hasUpperLowerNumber = hasUpper && hasLower && hasNumber;

    final hasSpecialChar =
    RegExp(r'[!@#$%^&*_\-+=()]').hasMatch(password);

    return PasswordRuleResult(
      lengthValid: lengthValid,
      hasUpperLowerNumber: hasUpperLowerNumber,
      hasSpecialChar: hasSpecialChar,
    );
  }
  static String? required(
      String? value, {
        String message = 'Không được để trống',
      }) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }
}

