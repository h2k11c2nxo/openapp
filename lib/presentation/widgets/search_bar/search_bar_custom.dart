import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

class SearchBarCustom extends StatelessWidget {
  const SearchBarCustom({
    super.key,
    required this.controller,
    this.searchChange,
    this.submitSearch,
    this.hintText,
    this.onCancel,
    this.onCleared,
    this.cancelStyle,
    this.fillColor = BaseColor.white,
    this.enabled = true,
    this.cancelTextColor,
    this.prefixIcon,
    required this.showClear,
  });

  final ValueChanged<String?>? searchChange;

  final Function(String?)? submitSearch;

  final TextEditingController controller;

  final String? hintText;

  final VoidCallback? onCancel;

  final VoidCallback? onCleared;

  final TextStyle? cancelStyle;

  final Color? cancelTextColor;

  final Color fillColor;

  final bool enabled;

  final Widget? prefixIcon;
  final bool showClear;

  @override
  Widget build(BuildContext context) {
    return AppTextFieldCustomWidget(
      showClear: showClear,
      enabled: enabled,
      hintText: hintText,
      prefixIcon: prefixIcon,
      controller: controller,
      borderRadius: 4,
      onCleared: onCleared,
      isSearchBar: true,
      onEditingComplete: () {
        submitSearch?.call(controller.text);
      },
      textInputAction: TextInputAction.search,
      onChanged: (v) {
        searchChange?.call(v);
      },
      initialTextStyle: AppTextStyle.textCaptionC4.copyWith(color: BaseColor.white),
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(
        inputColor: AppColors.textPrimary,
        labelColor: AppColors.textWhite,
        fillColor: fillColor,
        enabledBorderColor: Colors.transparent,
      ),
    );
  }
}
