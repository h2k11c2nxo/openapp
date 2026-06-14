import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ConfirmPhoneInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String? initialValue;
  const ConfirmPhoneInput({super.key, required this.onChanged, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      initialValue: initialValue,
      maxLength: Constants.maxPhoneLength,
      validator: (value) {
        return Validator.phoneValidate(value);
      },
      onChanged: onChanged,
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.phone.tr(),
      hintText: LocaleKeys.enter_phone.tr(),
    );
  }
}
