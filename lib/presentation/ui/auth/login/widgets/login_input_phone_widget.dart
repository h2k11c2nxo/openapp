import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class LoginInputPhoneWidget extends StatelessWidget {
  const LoginInputPhoneWidget({super.key, required this.onChangePhone});
  final Function(String?) onChangePhone;

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.phone.tr(),
      validator: (value) => Validator.phoneValidate(value),
      maxLength: Constants.maxPhoneLength,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(Constants.phonePattern))],
      onChanged: onChangePhone,
    );
  }
}
