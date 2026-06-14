import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ConfirmRegisterNameInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String? initialValue;
  const ConfirmRegisterNameInput({super.key, required this.onChanged, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      validator: (v) {
        return Validator.required(v, message: LocaleKeys.please_enter_display_name.tr());
      },
      initialValue: initialValue,
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.display_name.tr(),
      isRequired: true,
      onChanged: onChanged,
      hintText: LocaleKeys.enter_display_name.tr(),
    );
  }
}
