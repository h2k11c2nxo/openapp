import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ConfirmRegisterPasswordInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String? initialValue;
  const ConfirmRegisterPasswordInput({super.key, required this.onChanged, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      obscureText: true,
      initialValue: initialValue,
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.password.tr(),
      isRequired: true,
      onChanged: onChanged,
      hintText: LocaleKeys.enter_password.tr(),
    );
  }
}
