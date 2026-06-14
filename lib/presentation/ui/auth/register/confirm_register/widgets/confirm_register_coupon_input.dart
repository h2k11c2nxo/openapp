import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class ConfirmRegisterCouponInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String? initialValue;
  const ConfirmRegisterCouponInput({super.key, required this.onChanged, this.initialValue});

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      initialValue: initialValue,
      onChanged: onChanged,
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.reference_code.tr(),
      hintText: LocaleKeys.enter_reference_code_no_required.tr(),
    );
  }
}
