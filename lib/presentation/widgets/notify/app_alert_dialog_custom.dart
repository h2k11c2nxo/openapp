import 'package:flutter/material.dart';

class AppAlertDialogCustom extends AlertDialog {
  final EdgeInsetsGeometry? contentPadding;
  AppAlertDialogCustom({
    super.key,
    super.icon,
    super.iconColor,
    super.iconPadding,
    super.title,
    super.titleTextStyle,
    Widget? content,
    super.contentTextStyle,
    super.actions,
    super.actionsPadding,
    super.actionsAlignment,
    super.actionsOverflowAlignment,
    super.actionsOverflowDirection,
    super.actionsOverflowButtonSpacing,
    super.buttonPadding,
    super.backgroundColor,
    super.elevation,
    super.shadowColor,
    super.surfaceTintColor,
    super.semanticLabel,
    super.clipBehavior,
    super.shape,
    super.alignment,
    this.contentPadding =  const EdgeInsets.only(top: 16),
  }) : super(
    insetPadding:
    const EdgeInsets.all(16),
    titlePadding:
    const EdgeInsets.only( bottom: 16, left: 16, right: 16, top: 24),
    contentPadding: contentPadding,
    content: _Content(child: content),
  );
}

class _Content extends StatelessWidget {
  const _Content({this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: MediaQuery.of(context).size.width - 32, child: child);
  }
}