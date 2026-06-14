import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/tap_detector/single_tap_detector.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletonizer/skeletonizer.dart';

part 'master_search_bottom_sheet_v2.dart';

class SearchBottomSheetV2<T> extends StatefulWidget {
  final SearchController<T> controller;
  final String title;
  final String? hintText;
  final SearchItemTitleBuilder<T> titleBuilder;
  final ItemWidgetBuilder<T> itemBuilder;
  final SearchBottomSheetConfig config;
  final EdgeInsetsGeometry? buttonPadding;
  final LeadingOption? leadingOption;
  final VoidCallback? onClose;
  final T? initialData;
  final Widget? separatorWidget;
  final Widget? leftButtonWidget;
  final List<int>? defaultIndexes;

  // Callbacks
  final SingleSelectCallback<T>? onSingleSelect;
  final MultiSelectCallback<T>? onMultiSelect;

  const SearchBottomSheetV2._({
    super.key,
    required this.controller,
    required this.title,
    this.hintText,
    required this.titleBuilder,
    required this.itemBuilder,
    required this.config,
    this.buttonPadding,
    this.leadingOption,
    this.onClose,
    this.initialData,
    this.separatorWidget,
    this.leftButtonWidget,
    this.defaultIndexes,
    this.onSingleSelect,
    this.onMultiSelect,
  });

  factory SearchBottomSheetV2.singleSelect({
    Key? key,
    required SearchController<T> controller,
    required String title,
    String? hintText,
    required SearchItemTitleBuilder<T> titleBuilder,
    required ItemWidgetBuilder<T> itemBuilder,
    SearchBottomSheetConfig? config,
    EdgeInsetsGeometry? buttonPadding,
    LeadingOption? leadingOption,
    VoidCallback? onClose,
    T? initialData,
    Widget? separatorWidget,
    Widget? leftButtonWidget,
    List<int>? defaultIndexes,
    SingleSelectCallback<T>? onSelect,
  }) {
    return SearchBottomSheetV2._(
      key: key,
      controller: controller,
      title: title,
      hintText: hintText,
      titleBuilder: titleBuilder,
      itemBuilder: itemBuilder,
      config: config ?? SearchBottomSheetConfig.singleSelect(),
      buttonPadding: buttonPadding,
      leadingOption: leadingOption,
      onClose: onClose,
      initialData: initialData,
      separatorWidget: separatorWidget,
      leftButtonWidget: leftButtonWidget,
      defaultIndexes: defaultIndexes,
      onSingleSelect: onSelect,
    );
  }

  factory SearchBottomSheetV2.multiSelect({
    Key? key,
    required SearchController<T> controller,
    required String title,
    String? hintText,
    required SearchItemTitleBuilder<T> titleBuilder,
    required ItemWidgetBuilder<T> itemBuilder,
    SearchBottomSheetConfig? config,
    EdgeInsetsGeometry? buttonPadding,
    LeadingOption? leadingOption,
    VoidCallback? onClose,
    T? initialData,
    Widget? separatorWidget,
    Widget? leftButtonWidget,
    List<int>? defaultIndexes,
    MultiSelectCallback<T>? onSelect,
  }) {
    return SearchBottomSheetV2._(
      key: key,
      controller: controller,
      title: title,
      hintText: hintText,
      titleBuilder: titleBuilder,
      itemBuilder: itemBuilder,
      config: config ?? SearchBottomSheetConfig.multiSelect(),
      buttonPadding: buttonPadding,
      leadingOption: leadingOption,
      onClose: onClose,
      initialData: initialData,
      separatorWidget: separatorWidget,
      leftButtonWidget: leftButtonWidget,
      defaultIndexes: defaultIndexes,
      onMultiSelect: onSelect,
    );
  }

  bool get isSingleSelect => onMultiSelect == null;

  @override
  State<SearchBottomSheetV2<T>> createState() => _SearchBottomSheetV2State<T>();
}

class _SearchBottomSheetV2State<T> extends State<SearchBottomSheetV2<T>> {
  late final SearchController<T> _controller;
  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _controller.initialize();
    _setupScrollListener();
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        _controller.loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  void _handleItemSelect(T item) {
    if (widget.isSingleSelect) {
      widget.onSingleSelect?.call(item);
      if (widget.config.shouldPopOnSelect) {
        Navigator.of(context).pop(item);
      }
    } else {
      _controller.toggleItemSelection(item);
    }
  }

  void _handleSubmit() {
    final selectedItems = _controller.selectedItems;
    widget.onMultiSelect?.call(selectedItems);
    Navigator.of(context).pop(selectedItems);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BaseColor.transparent,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            _buildHandle(),
            Gap(8),
            _buildHeader(),
            if (widget.config.showSearchBar) ...[Gap(12), _buildSearchField()],
            Gap(24),
            Expanded(child: _buildContent()),
            if (widget.config.showSubmitButton || widget.config.showCancelButton) _buildBottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Center(
      child: Container(
        margin: EdgeInsets.only(top: 4),
        height: 5,
        width: 48,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: AppColors.textDisabled),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLeading(),
          Expanded(
            child: Text(
              widget.title,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: AppTextStyle.textSubtitleS4.copyWith(color: AppColors.textPrimary),
            ),
          ),
          _buildAction(),
        ],
      ),
    );
  }

  Widget _buildLeading() {
    final leading = widget.leadingOption;
    if (leading == null) return const SizedBox(width: 48);

    if (leading.widget != null) return leading.widget!;

    return SingleTapDetector(
      onTap: () {
        if (widget.config.shouldPopOnSelect) {
          Navigator.pop(context);
        }
        leading.onTap?.call();
      },
      child: Text(leading.title ?? 'Xoá', style: AppTextStyle.textBodyB5.copyWith(color: AppColors.textActivePrimary)),
    );
  }

  Widget _buildAction() {
    if (!widget.config.showRightHeader) {
      return const SizedBox(width: 48);
    }

    return SingleTapDetector(
      onTap: () {
        Navigator.pop(context);
        widget.onClose?.call();
      },
      child: AppImage('Assets.icons.icClear', width: 20, height: 20),
    );
  }

  Widget _buildSearchField() {
    return AppTextFieldCustomWidget(
      controller: _searchController,
      hintText: widget.hintText ?? 'Tìm kiếm...',
      hintTextStyle: AppTextStyle.textCaptionC4.copyWith(color: NeutralColor.s300),
      labelTextStyle: AppTextStyle.textCaptionC4.copyWith(),
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => FocusScope.of(context).unfocus(),
      onChanged: _controller.search,
      prefixIcon: AppImage('Assets.icons.icSearch', width: 20, height: 20, color: AppColors.textQuaternary),
      icClear: AppImage('Assets.icons.icCloseCircle.path', width: 16, height: 16, color: NeutralColor.s900),
      showClear: true,
      onCleared: () {
        _searchController.clear();
        _controller.clearSearch();
      },
      textFieldInputCustomColor: TextFieldInputCustomColor.custom(),
    );
  }

  Widget _buildContent() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        switch (_controller.state) {
          case SearchState.loading:
            return _buildLoadingState();
          case SearchState.error:
            return _buildErrorState();
          case SearchState.empty:
            return _buildEmptyState();
          default:
            return _buildList();
        }
      },
    );
  }

  Widget _buildLoadingState() {
    return Skeletonizer(
      child: ListView.separated(
        itemCount: 4,
        itemBuilder: (context, index) {
          return Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(8)),
          );
        },
        separatorBuilder: (context, index) => Gap(12),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red),
            Gap(16),
            Text(_controller.errorMessage ?? 'Đã xảy ra lỗi', style: AppTextStyle.textBodyB4),
            Gap(16),
            ElevatedButton(onPressed: _controller.initialize, child: Text('Thử lại')),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Gap(80),
          AppImage('Assets.images.imgNoData', width: 160, height: 160),
          Gap(16),
          Text('Không tìm thấy kết quả!', style: AppTextStyle.textBodyB4),
        ],
      ),
    );
  }

  Widget _buildList() {
    return SmartRefresher(
      controller: _refreshController,
      enablePullUp: _controller.hasMore,
      onRefresh: () async {
        await _controller.initialize();
        _refreshController.refreshCompleted();
      },
      onLoading: () async {
        await _controller.loadMore();
        _refreshController.loadComplete();
      },
      child: ListView.separated(
        shrinkWrap: true,
        controller: _scrollController,
        itemCount: _controller.items.length + (_controller.state == SearchState.loadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _controller.items.length) {
            return Center(
              child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()),
            );
          }

          final item = _controller.items[index];
          return _buildItem(item);
        },
        separatorBuilder: (context, index) {
          if (widget.config.showSeparator) {
            return widget.separatorWidget ?? const Divider();
          }
          return Gap(4);
        },
      ),
    );
  }

  Widget _buildItem(SelectableItem<T> item) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: GestureDetector(
        onTap: () => _handleItemSelect(item.data),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: widget.itemBuilder(context, item.data, item.isSelected),
        ),
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: widget.buttonPadding ?? EdgeInsets.all(16),
      child: Row(
        children: [
          if (widget.config.showCancelButton)
            Expanded(
              child: OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: Text('Hủy')),
            ),
          if (widget.config.showCancelButton) Gap(16),
          if (widget.config.showSubmitButton)
            Expanded(
              child: ElevatedButton(
                onPressed: _controller.selectedItems.isNotEmpty ? _handleSubmit : null,
                child: Text('Xác nhận'),
              ),
            ),
        ],
      ),
    );
  }
}
