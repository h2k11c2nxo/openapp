import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class PersonalProfileNameInputWidget extends StatelessWidget {
  const PersonalProfileNameInputWidget({super.key, this.name});
  final String? name;

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.full_name.tr(),
      isRequired: true,
      initialValue: name,
      readOnly: true,
      enabled: false,
    );
  }
}
