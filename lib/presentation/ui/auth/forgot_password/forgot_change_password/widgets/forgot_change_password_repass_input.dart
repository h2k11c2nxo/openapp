import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ForgotChangePasswordRepassInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String password;
  final String? initialValue;
  const ForgotChangePasswordRepassInput({super.key, required this.onChanged, required this.password, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      obscureText: true,
      maxLength: Constants.maxPassLength,
      onChanged: (v) => onChanged(v),
      validator: (value) {
        return Validator.confirmPassword(password, value);
      },
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.confirm_password.tr(),
      isRequired: true,
      hintText: LocaleKeys.repeat_password.tr(),
    );
  }
}
