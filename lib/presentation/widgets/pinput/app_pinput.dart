import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/string_extensions.dart';
import 'package:pinput/pinput.dart';

class AppPinPut extends StatefulWidget {
  const AppPinPut({
    super.key,
    this.controller,
    this.length = 6,
    this.autoFocus = true,
    this.inputFormatters,
    this.onChanged,
    this.onCompleted,
    this.onSubmitted,
    this.errorText,
    this.enabled = true,
    this.readOnly = false,
    this.focusNode,
    this.validator,
    this.obscureText = false,
    this.hasErrorServer = false,
  });

  final FocusNode? focusNode;

  final TextEditingController? controller;

  final int length;
  final bool autoFocus;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String)? onChanged;
  final Function(String)? onCompleted;
  final Function(String)? onSubmitted;

  final String? errorText;
  final bool enabled;
  final bool readOnly;
  final Function(String?)? validator;
  final bool obscureText;
  final bool hasErrorServer;

  @override
  State<AppPinPut> createState() => _AppPinPutState();
}

class _AppPinPutState extends State<AppPinPut> {
  late FocusNode _focusNode;
  late final _controller = widget.controller;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(() {
      if (widget.errorText.isNotNullOrEmpty) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48,
      height: 60,
      textStyle: AppTextStyle.textSubtitleS2,
      decoration: BoxDecoration(
        color: BaseColor.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: widget.hasErrorServer ? RedColor.s600 : NeutralColor.s100),
      ),
    );
    return Focus(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pinput(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            separatorBuilder: (_) => const Gap(12),
            focusNode: _focusNode,
            controller: _controller,
            obscureText: widget.obscureText,
            obscuringCharacter: '*',
            inputFormatters: widget.inputFormatters ?? [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
            autofocus: widget.autoFocus,
            length: widget.length,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            errorTextStyle: AppTextStyle.textBodyB7.copyWith(color: RedColor.s600),
            scrollPadding: EdgeInsets.all(MediaQuery.viewInsetsOf(context).bottom + 60),
            defaultPinTheme: (widget.errorText?.isEmpty ?? true)
                ? defaultPinTheme
                : defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration?.copyWith(border: Border.all(color: RedColor.s600)),
                  ),
            focusedPinTheme: defaultPinTheme.copyWith(
              decoration: defaultPinTheme.decoration?.copyWith(border: Border.all(color: PrimaryColor.s500)),
            ),
            disabledPinTheme: defaultPinTheme.copyWith(
              decoration: defaultPinTheme.decoration?.copyWith(color: NeutralColor.s100),
            ),
            errorPinTheme: defaultPinTheme.copyWith(
              decoration: defaultPinTheme.decoration?.copyWith(border: Border.all(color: RedColor.s600)),
            ),
            onChanged: widget.onChanged,
            onCompleted: widget.onCompleted,
            onSubmitted: widget.onSubmitted,
            validator: (v) {
              return widget.validator?.call(v);
            },
          ),
          Visibility(
            visible: widget.errorText.isNotNullOrEmpty,
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(widget.errorText ?? '', style: AppTextStyle.textBodyB7.copyWith(color: RedColor.s600)),
            ),
          ),
        ],
      ),
    );
  }
}
