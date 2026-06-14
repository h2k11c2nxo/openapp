import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/presentation/widgets/loading/load_empty.dart';
import 'package:mp_driverplus_app/presentation/widgets/loading/load_error.dart';
import 'package:mp_driverplus_app/presentation/widgets/loading/loading_list_widget.dart';
import 'package:mp_driverplus_app/presentation/widgets/loading/loading_row_shimmer_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ListViewCommonWidget extends StatelessWidget {
  final List<Widget>? items;
  final Widget? emptyWidget;
  final Widget? child;
  final bool enablePullDown;
  final bool enablePullUp;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoading;
  final RefreshController controller;
  final bool isLoading;
  final bool isInitial;
  final bool isFailure;
  final bool isEmpty;
  final Widget? separator;
  final double? separatorHeightLoading;
  final double? rowHeightLoading;
  final Axis scrollDirection;
  final EdgeInsetsGeometry? padding;

  const ListViewCommonWidget({
    super.key,
    this.items,
    this.emptyWidget,
    required this.controller,
    this.enablePullDown = true,
    this.enablePullUp = true,
    this.onRefresh,
    this.onLoading,
    this.separator,
    this.separatorHeightLoading,
    this.child,
    this.scrollDirection = Axis.vertical,
    this.isLoading = false,
    this.isFailure = false,
    this.isEmpty = false,
    this.isInitial = false,
    this.padding,
    this.rowHeightLoading,
  });

  Future<void> _handleRefresh() async {
    await onRefresh?.call();
    controller.refreshCompleted();
  }

  Future<void> _handleLoading() async {
    await onLoading?.call();
    controller.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    if (isInitial) {
      return LoadingListWidget(rowPadding: EdgeInsets.zero, padding: padding, separatorHeight: separatorHeightLoading);
    }

    if (isLoading) {
      return scrollDirection == Axis.horizontal
          ? LoadingRowShimmerWidget(padding: const EdgeInsets.all(6), height: rowHeightLoading ?? 134)
          : LoadingListWidget(
              rowPadding: EdgeInsets.zero,
              padding: padding,
              separatorHeight: separatorHeightLoading,
              rowHeight: rowHeightLoading ?? 134,
            );
    }

    if (isFailure) {
      return LoadError(
        onRefresh: _handleRefresh,
        logo: 'Assets.images.imgNoData,',
        text: "Đã có lỗi xảy ra, vui lòng thử lại sau",
        textStyle: AppTextStyle.textSubtitleS5,
      );
    }

    if (isEmpty || (items != null && (items?.isEmpty ?? false))) {
      return emptyWidget ??
          LoadEmpty(
            logo: 'Assets.images.imgNoData',
            text: "Không tồn tại dữ liệu",
            textStyle: AppTextStyle.textHeadingH5,
            onRefresh: _handleRefresh,
          );
    }

    return SmartRefresher(
      footer: const ClassicFooter(
        idleIcon: SizedBox.shrink(),
        canLoadingText: "",
        idleText: "",
        failedText: "",
        noDataText: "",
        loadingText: "",
      ),
      enablePullDown: enablePullDown,
      enablePullUp: enablePullUp,
      onRefresh: _handleRefresh,
      onLoading: _handleLoading,
      scrollDirection: scrollDirection,
      controller: controller,
      child:
          child ??
          ListView.separated(
            padding: padding,
            itemCount: items?.length ?? 0,
            separatorBuilder: (_, __) => separator ?? Gap(separatorHeightLoading ?? 0),
            itemBuilder: (_, index) => items![index],
          ),
    );
  }
}
