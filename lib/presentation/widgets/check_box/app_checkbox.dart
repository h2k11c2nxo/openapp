import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/string_extensions.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class AppCheckBox extends StatefulWidget {
  const AppCheckBox({
    super.key,
    required this.onChanged,
    required this.value,
    this.autofocus = false,
    this.focusNode,
    this.tileStyle,
    this.title,
    this.enabled = true,
    this.titleWidget,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.marginLabel = 8,
    this.size = 20,
  });

  final ValueChanged<bool>? onChanged;

  final bool value;

  final bool autofocus;

  final FocusNode? focusNode;

  final TextStyle? tileStyle;

  final String? title;

  final Widget? titleWidget;

  final CrossAxisAlignment crossAxisAlignment;

  final bool enabled;

  final double marginLabel;

  final double size;

  @override
  State<AppCheckBox> createState() => _AppCheckBoxState();
}

class _AppCheckBoxState extends State<AppCheckBox> {
  Color get _background {
    if (!widget.enabled) {
      return NeutralColor.s200;
    }
    switch (widget.value) {
      case false:
        return BaseColor.white;
      case true:
        return PrimaryColor.s600;
    }
  }

  Color get _iconColor {
    if (!widget.enabled) {
      return NeutralColor.s300;
    }
    switch (widget.value) {
      case false:
        return BaseColor.white;
      case true:
        return BaseColor.white;
    }
  }

  Color get _borderColor {
    if (!widget.enabled) {
      return Colors.transparent;
    }
    switch (widget.value) {
      case false:
        return NeutralColor.s200;
      case true:
        return Colors.transparent;
    }
  }

  Color get _labelColor {
    if (!widget.enabled) {
      return NeutralColor.s300;
    }
    switch (widget.value) {
      case false:
        return NeutralColor.s900;
      case true:
        return NeutralColor.s900;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      focusNode: widget.focusNode,
      child: Row(
        crossAxisAlignment: widget.crossAxisAlignment,
        children: [
          InkResponse(
            highlightShape: BoxShape.rectangle,
            containedInkWell: true,
            canRequestFocus: widget.enabled,
            onTap: widget.onChanged != null
                ? () {
                    widget.onChanged!(!widget.value);
                  }
                : null,
            child: Container(
              height: widget.size,
              width: widget.size,
              decoration: BoxDecoration(
                color: _background,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: _borderColor),
              ),
              alignment: Alignment.center,
              child: AppImage(
                Assets.icons.icCheckCb,
                width: widget.size / 1.6,
                height: widget.size / 1.6,
                color: _iconColor,
              ),
            ),
          ),
          if (widget.title.isNotNullOrEmpty || widget.titleWidget != null) SizedBox(width: widget.marginLabel),
          Expanded(
            child:
                widget.titleWidget ??
                Text(
                  widget.title!,
                  style: (widget.tileStyle ?? AppTextStyle.textCaptionC5).copyWith(color: _labelColor),
                ),
          ),
        ],
      ),
    );
  }
}
