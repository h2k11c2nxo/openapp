import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/tap_detector/single_tap_detector.dart';

class AppTextFieldCustomWidget extends StatefulWidget {
  final String? label;
  final TextStyle? labelTextStyle;
  final String? hintText;
  final TextStyle? hintTextStyle;
  final String? helperText;
  final TextStyle? helperTextStyle;
  final String? initialValue;
  final TextStyle? initialTextStyle;
  final TextStyle? errorTextStyle;

  final TextEditingController? controller;
  final Function? onEditingComplete;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final FocusNode? focusNode;
  final ValueChanged<String>? onSubmitted;
  final Function(String)? onChanged;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final String obscuringCharacter;
  final TextFieldInputCustomColor textFieldInputCustomColor;

  final bool autofocus;
  final bool enabled;
  final bool autocorrect;
  final bool isRequired;
  final int maxLines;
  final int minLines;
  final bool obscureText;
  final bool isEnableSuffixIcon;
  final Widget? prefixIcon;
  final bool showClear;
  final VoidCallback? onTapSuffix;
  final VoidCallback? onCleared;
  final double borderRadius;
  final Color suffixColor;
  final Widget? suffixWidget;
  final EdgeInsetsGeometry suffixPadding;
  final VoidCallback? onTap;
  final bool readOnly;
  final int? maxLength;
  final Key? fieldKey;
  final Widget? icClear;
  final bool isShowCountCharacter;
  final ScrollController? scrollController;
  final TextAlign textAlign;
  final bool isSearchBar;
  final AutovalidateMode autovalidateMode;

  const AppTextFieldCustomWidget({
    super.key,
    this.label,
    this.onChanged,
    this.labelTextStyle,
    this.hintText,
    this.hintTextStyle,
    this.helperText,
    this.helperTextStyle,
    this.initialValue,
    this.initialTextStyle,
    this.errorTextStyle,
    this.controller,
    this.onEditingComplete,
    this.inputFormatters,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.focusNode,
    this.onSubmitted,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
    this.enabled = true,
    this.autocorrect = true,
    this.maxLines = 1,
    this.minLines = 1,
    this.isEnableSuffixIcon = false,
    this.prefixIcon,
    this.isRequired = false,
    this.obscureText = false,
    this.obscuringCharacter = '*',
    required this.textFieldInputCustomColor,
    this.showClear = false,
    this.onTapSuffix,
    this.onCleared,
    this.borderRadius = 8,
    this.suffixColor = AppColors.textPrimary,
    this.suffixWidget,
    this.suffixPadding = EdgeInsets.zero,
    this.onTap,
    this.readOnly = false,
    this.maxLength,
    this.fieldKey,
    this.icClear,
    this.isShowCountCharacter = false,
    this.scrollController,
    this.textAlign = TextAlign.start,
    this.isSearchBar = false,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  @override
  State<AppTextFieldCustomWidget> createState() => _AppTextFieldCustomWidgetState();
}

class _AppTextFieldCustomWidgetState extends State<AppTextFieldCustomWidget> {
  late bool _isObscure;
  late OutlineInputBorder _fieldBorder;
  late final TextEditingController _editingController;
  final ValueNotifier<bool> _isClear = ValueNotifier(false);
  final ValueNotifier<int> _charCount = ValueNotifier(0);
  late VoidCallback _textChangeListener;

  @override
  void initState() {
    super.initState();
    _fieldBorder = OutlineInputBorder(borderRadius: BorderRadius.circular(widget.borderRadius));
    _isObscure = widget.obscureText;
    _editingController = widget.controller ?? TextEditingController(text: widget.initialValue);
    _charCount.value = _editingController.text.length;

    _textChangeListener = () {
      if (mounted) {
        _charCount.value = _editingController.text.length;
        _isClear.value = _editingController.text.trim().isNotEmpty;
      }
    };

    _editingController.addListener(_textChangeListener);

    // _editingController.addListener(() {
    //   _charCount.value = _editingController.text.length;
    //   _isClear.value = _editingController.text.trim().isNotEmpty;
    // });
  }

  @override
  void didUpdateWidget(covariant AppTextFieldCustomWidget oldWidget) {
    if (oldWidget.initialValue != widget.initialValue && widget.controller == null) {
      _editingController.text = widget.initialValue ?? '';
    }
    _isClear.value = widget.showClear && _editingController.text.trim() != '';
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.label != null && widget.label!.isNotEmpty) ...[
              Row(
                children: [
                  Text(
                    widget.label!,
                    style:
                        widget.labelTextStyle ??
                        AppTextStyle.textSubtitleS5.copyWith(
                          color: widget.enabled ? AppColors.textPrimary : AppColors.textTertiary,
                        ),
                  ),
                  if (widget.isRequired) ...[
                    const Text(
                      ' *',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 20 / 14,
                        color: Color(0xffED1F42),
                      ),
                    ),
                  ],
                ],
              ),
              const Gap(8),
            ],
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    TextFormField(
                      scrollPhysics: AlwaysScrollableScrollPhysics(),
                      textAlign: widget.textAlign,
                      scrollController: widget.scrollController,
                      key: widget.fieldKey,
                      maxLength: widget.maxLength,
                      onTap: widget.onTap,
                      obscureText: _isObscure,
                      obscuringCharacter: widget.obscuringCharacter,
                      enabled: widget.enabled,
                      textCapitalization: widget.textCapitalization,
                      onFieldSubmitted: widget.onSubmitted,
                      autocorrect: widget.autocorrect,
                      controller: _editingController,
                      inputFormatters: widget.inputFormatters,
                      keyboardType: widget.keyboardType,
                      style: (widget.initialTextStyle ?? AppTextStyle.textCaptionC7).copyWith(
                        color: widget.textFieldInputCustomColor.inputColor,
                      ),
                      autofillHints: widget.autofillHints,
                      textInputAction: widget.textInputAction,
                      validator: widget.validator,
                      autovalidateMode: widget.autovalidateMode,
                      autofocus: widget.autofocus,
                      focusNode: widget.focusNode,
                      minLines: widget.minLines,
                      maxLines: widget.maxLines,
                      cursorColor: Colors.black54,
                      cursorErrorColor: Colors.red[200],
                      onEditingComplete: () {
                        widget.onEditingComplete?.call();
                      },
                      onChanged: (value) {
                        _isClear.value = value.isNotEmpty;
                        widget.onChanged?.call(value);
                      },
                      decoration: getInputDecoration(context, widget.textFieldInputCustomColor),
                      scrollPadding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom + 40),
                      readOnly: widget.readOnly,
                    ),
                    if (widget.isShowCountCharacter)
                      Positioned(
                        right: 12,
                        bottom: 6,
                        top: 98,
                        child: ValueListenableBuilder<int>(
                          valueListenable: _charCount,
                          builder: (context, value, _) {
                            return Text(
                              '$value',
                              style: const TextStyle(fontSize: 12, color: AppColors.textQuaternary),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ],
            ),
            if (widget.helperText != null && widget.helperText!.isNotEmpty) ...[
              const Gap(8),
              Text(widget.helperText!, style: widget.helperTextStyle),
            ],
          ],
        );
      },
    );
  }

  InputDecoration getInputDecoration(BuildContext context, TextFieldInputCustomColor customColor) {
    return InputDecoration(
      hintText: widget.hintText ?? 'Nhập ${widget.label?.toLowerCase() ?? ''}',
      hintStyle: widget.hintTextStyle ?? AppTextStyle.textCaptionC7.copyWith(color: NeutralColor.s400),
      alignLabelWithHint: true,
      isDense: true,
      fillColor: widget.enabled ? customColor.fillColor : customColor.fillColorDisble,
      filled: true,
      contentPadding: widget.isSearchBar
          ? EdgeInsets.symmetric(vertical: 10, horizontal: 8)
          : EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      errorStyle: widget.errorTextStyle,
      helperStyle: widget.helperTextStyle,
      enabledBorder: _fieldBorder.copyWith(borderSide: BorderSide(color: customColor.enabledBorderColor)),
      border: _fieldBorder,
      disabledBorder: _fieldBorder.copyWith(borderSide: BorderSide(color: customColor.disbleBorderColor)),
      focusedBorder: widget.onTap != null
          ? _fieldBorder.copyWith(borderSide: BorderSide(color: customColor.disbleBorderColor))
          : _fieldBorder.copyWith(borderSide: BorderSide(color: customColor.focusBorderColor)),
      errorBorder: _fieldBorder.copyWith(borderSide: BorderSide(color: customColor.errorBorderColor)),
      focusedErrorBorder: _fieldBorder.copyWith(borderSide: BorderSide(color: customColor.errorBorderColor)),
      suffixIcon: _suffixIconWidget(),
      prefixIcon: widget.prefixIcon != null
          ? Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: widget.prefixIcon)
          : null,
      prefixIconConstraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      suffixIconConstraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      errorMaxLines: 4,
      counterText: '', // disable Flutter default counter
    );
  }

  Widget? _suffixIconWidget() {
    if (widget.isEnableSuffixIcon) {
      return InkResponse(
        onTap: widget.onTapSuffix,
        child: Padding(padding: widget.suffixPadding, child: widget.suffixWidget),
      );
    }
    if (widget.obscureText) {
      return SingleTapDetector(
        onTap: () {
          setState(() {
            _isObscure = !_isObscure;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: AppImage(
            _isObscure ? Assets.icons.icEyeSlash : Assets.icons.icEye,
            width: 20,
            height: 20,
            color: AppColors.textQuaternary,
          ),
        ),
      );
    }
    if (widget.showClear) {
      return ValueListenableBuilder(
        valueListenable: _isClear,
        builder: (context, val, child) {
          return Visibility(
            visible: val,
            child: InkResponse(
              onTap: _onClear,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: widget.icClear ?? AppImage('Assets.icons.icClear', inPackage: true, width: 20, height: 20),
              ),
            ),
          );
        },
      );
    }
    return null;
  }

  void _onClear() {
    _isClear.value = false;
    _editingController.clear();
    widget.onCleared?.call();
  }

  @override
  void dispose() {
    _editingController.removeListener(_textChangeListener);
    _isClear.dispose();
    _charCount.dispose();
    if (widget.controller == null) {
      _editingController.dispose();
    }
    super.dispose();
  }
}

class TextFieldInputCustomColor {
  final Color labelColor;
  final Color inputColor;
  final Color enabledBorderColor;
  final Color focusBorderColor;
  final Color errorBorderColor;
  final Color disbleBorderColor;
  final Color fillColor;
  final Color fillColorDisble;

  const TextFieldInputCustomColor._({
    required this.labelColor,
    required this.inputColor,
    required this.enabledBorderColor,
    required this.focusBorderColor,
    required this.errorBorderColor,
    required this.disbleBorderColor,
    required this.fillColor,
    required this.fillColorDisble,
  });

  factory TextFieldInputCustomColor.custom({
    Color labelColor = AppColors.textPrimary,
    Color inputColor = AppColors.textPrimary,
    Color enabledBorderColor = AppColors.borderPrimary,
    Color focusBorderColor = AppColors.borderActive,
    Color errorBorderColor = AppColors.borderError,
    Color disbleBorderColor = AppColors.borderPrimary,
    Color fillColor = AppColors.textWhite,
    Color fillColorDisble = AppColors.borderPrimary,
  }) => TextFieldInputCustomColor._(
    labelColor: labelColor,
    inputColor: inputColor,
    enabledBorderColor: enabledBorderColor,
    focusBorderColor: focusBorderColor,
    errorBorderColor: errorBorderColor,
    disbleBorderColor: disbleBorderColor,
    fillColor: fillColor,
    fillColorDisble: fillColorDisble,
  );
}
