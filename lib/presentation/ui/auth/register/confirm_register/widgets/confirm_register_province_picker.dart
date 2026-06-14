import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/core/extensions/context_extensions.dart';
import 'package:mp_driverplus_app/core/utils/validators.dart';
import 'package:mp_driverplus_app/models/entities/response/config/province_entity.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/search_list_simple_item/search_list_simple_item_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

GlobalKey<FormState> _key = GlobalKey<FormState>();

class ConfirmRegisterProvincePicker extends StatelessWidget {
  final List<ProvinceEntity> listData;
  final Function(int?) onSelect;
  final ProvinceEntity? initialData;
  const ConfirmRegisterProvincePicker({super.key, required this.listData, required this.onSelect, this.initialData});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _key,
      child: AppTextFieldCustomWidget(
        readOnly: true,
        isEnableSuffixIcon: true,
        validator: (v) {
          return Validator.required(v, message: LocaleKeys.please_choose_province.tr());
        },
        suffixPadding: EdgeInsets.only(right: 12),
        suffixWidget: AppImage(Assets.icons.icArrowDown, height: 20, width: 20, color: AppColors.textQuaternary),
        initialValue: initialData?.name,
        textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
        label: LocaleKeys.city.tr(),
        isRequired: true,
        onTap: () async {
          await showModalBottomSheet(
            context: context,
            builder: (context) {
              return SizedBox(
                height: context.mediaQuerySize.height / 2,
                child: SearchListSimpleItemWidget<ProvinceEntity>(
                  isShowRightHeaderWidget: false,
                  listData: listData,
                  onSelect: (selected) {
                    onSelect.call(selected.firstOrNull);
                  },
                  isItemSelected: (v) {
                    return v == initialData;
                  },
                  builder: (item) {
                    return item.name ?? '';
                  },
                  title: LocaleKeys.choose_province.tr(),
                  isShowButton: false,
                ),
              );
            },
          );
          _key.currentState?.validate();
        },
      ),
    );
  }
}
