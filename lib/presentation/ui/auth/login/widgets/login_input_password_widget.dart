import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class LoginInputPasswordWidget extends StatelessWidget {
  const LoginInputPasswordWidget({super.key, required this.onChangePassword});
  final Function(String?) onChangePassword;

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.password.tr(),
      obscureText: true,
      onChanged: onChangePassword,
    );
  }
}
