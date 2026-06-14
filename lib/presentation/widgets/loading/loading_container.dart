import 'package:flutter/material.dart';

import 'loading_widget.dart';

class LoadingContainer extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final Widget? loadingWidget;

  const LoadingContainer({
    super.key,
    required this.isLoading,
    required this.child,
    this.loadingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        child,
        if (isLoading) loadingWidget ?? const LoadingWidget(),
      ],
    );
  }
}
