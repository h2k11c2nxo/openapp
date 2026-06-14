import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ConfirmRegisterRepassInput extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final String password;
  final String? initialValue;
  const ConfirmRegisterRepassInput({super.key, this.onChanged, required this.password, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      obscureText: true,
      initialValue: initialValue,
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.confirm_password.tr(),
      validator: (v){
        return Validator.confirmPassword(password, v);
      },
      isRequired: true,
      onChanged: onChanged,
      hintText: LocaleKeys.repeat_password.tr(),
    );
  }
}
