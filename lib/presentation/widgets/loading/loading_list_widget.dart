import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/presentation/widgets/loading/loading_row_shimmer_widget.dart';

class LoadingListWidget extends StatelessWidget {
  final EdgeInsets rowPadding;
  final EdgeInsetsGeometry? padding;
  final double rowHeight;
  final double? separatorHeight;

  const LoadingListWidget({
    super.key,
    required this.rowPadding,
    this.padding,
    this.separatorHeight,
    this.rowHeight = 100,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: padding ?? const EdgeInsets.all(0),
      separatorBuilder: (context, index) => Gap(separatorHeight ?? 0),
      itemBuilder: (context, index) {
        return LoadingRowShimmerWidget(padding: rowPadding, height: rowHeight);
      },
      itemCount: 20,
      physics: const NeverScrollableScrollPhysics(),
    );
  }
}
