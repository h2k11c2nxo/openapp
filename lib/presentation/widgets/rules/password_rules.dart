import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class PasswordRules extends StatelessWidget {
  final String password;

  const PasswordRules({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final result = Validator.checkPassword(password);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PasswordRuleItem(isValid: result.lengthValid, text: 'Mật khẩu phải có từ 8 - 20 ký tự'),
        const SizedBox(height: 6),
        PasswordRuleItem(isValid: result.hasUpperLowerNumber, text: 'Bao gồm số, chữ viết hoa, chữ thường'),
        const SizedBox(height: 6),
        PasswordRuleItem(isValid: result.hasSpecialChar, text: 'Có ít nhất 1 kí tự đặc biệt !@#\$%^&*_-+=()'),
      ],
    );
  }
}

class PasswordRuleItem extends StatelessWidget {
  final bool isValid;
  final String text;

  const PasswordRuleItem({super.key, required this.isValid, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        isValid
            ? AppImage(Assets.icons.icTickCircleBold,width: 20, height: 20,)
            : AppImage(Assets.icons.icCheckLinear,width: 20, height: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: AppTextStyle.textCaptionC5.copyWith(color: AppColors.textSecondary)),
        ),
      ],
    );
  }
}
