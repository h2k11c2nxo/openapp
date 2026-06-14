import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class PersonalProfileCityInputWidget extends StatelessWidget {
  const PersonalProfileCityInputWidget({super.key, this.city});
  final String? city;

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
      label: LocaleKeys.city.tr(),
      isRequired: true,
      initialValue: city,
      readOnly: true,
      enabled: false,
    );
  }
}
