import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ForgotChangePasswordInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String? initialValue;
  const ForgotChangePasswordInput({super.key, required this.onChanged, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return  AppTextFieldCustomWidget(
      initialValue: initialValue,
      obscureText: true,
      maxLength: Constants.maxPassLength,
      onChanged: (v) =>onChanged(v),
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.create_new_password.tr(),
      isRequired: true,
      hintText: LocaleKeys.enter_password.tr(),
    );
  }
}
