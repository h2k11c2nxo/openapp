import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/string_extensions.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/check_box/app_checkbox.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:mp_driverplus_app/presentation/widgets/tap_detector/single_tap_detector.dart';
import 'package:mp_driverplus_app/presentation/widgets/text_field/app_text_field_custom_widget.dart';

typedef SearchListItemTitleBuilder<T> = String Function(T);

class LeadingOptions {
  const LeadingOptions({this.title, this.onTap, this.widget});

  final String? title;
  final VoidCallback? onTap;
  final Widget? widget;
}

class SearchListSimpleItemWidget<T> extends StatefulWidget {
  final List<T> listData;
  final List<int>? defaultIndexes;
  final String title;
  final String? hintText;
  final Function(List<int> selectedIndexes) onSelect;
  final bool showSearch;
  final bool isSingleChoice;
  final SearchListItemTitleBuilder<T> builder;
  final bool? isShowButton;
  final bool isShowButtonCancel;
  final bool isShowCheckBox;
  final EdgeInsetsGeometry? paddingButton;
  final bool isShowRightHeaderWidget;
  final LeadingOptions? leading;
  final bool shouldPop;
  final VoidCallback? onPop;
  final bool Function(T item)? isItemSelected;
  final bool isShowRadioButton;

  const SearchListSimpleItemWidget({
    super.key,
    required this.listData,
    this.defaultIndexes,
    this.hintText,
    required this.onSelect,
    required this.builder,
    required this.title,
    this.isSingleChoice = true,
    this.showSearch = true,
    this.isShowButton = true,
    this.isShowButtonCancel = false,
    this.isShowCheckBox = false,
    this.paddingButton,
    this.leading,
    this.isShowRightHeaderWidget = false,
    this.shouldPop = false,
    this.onPop,
    this.isItemSelected,
    this.isShowRadioButton = true,
  });

  @override
  State<SearchListSimpleItemWidget<T>> createState() => _SearchListSimpleItemWidgetState<T>();
}

class _SearchListSimpleItemWidgetState<T> extends State<SearchListSimpleItemWidget<T>> {
  List<T> listDataOriginal = [];
  List<T> listData = [];
  final TextEditingController controller = TextEditingController();
  List<int> selectedIndexes = [];

  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    listDataOriginal = List.from(widget.listData); // Create copy to avoid reference issues
    listData = List.from(widget.listData);
    selectedIndexes = List<int>.from(widget.defaultIndexes ?? []);

    int currentIndex = widget.defaultIndexes?.firstOrNull ?? 0;
    if (currentIndex < 0 || currentIndex >= widget.listData.length) {
      currentIndex = 0;
    }

    // Improved scroll calculation - use safer item height
    const itemHeight = 44.0; // 36 + 4 padding + 4 separator
    final initialOffset = currentIndex * itemHeight;
    scrollController = ScrollController(initialScrollOffset: initialOffset.clamp(0.0, double.infinity));
  }

  @override
  void dispose() {
    controller.dispose(); // Fix: dispose search controller
    scrollController.dispose();
    super.dispose();
  }

  void updateListData(List<T> listData) {
    setState(() {
      listDataOriginal = List.from(listData);
      this.listData = List.from(listData);
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.bgBase,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        ),
        padding: EdgeInsets.only(left: 16, right: 16, bottom: 20),
        child: Column(
          children: [
            Gap(8),
            // Handle bar
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 4),
                  height: 5,
                  width: 48,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(32), color: AppColors.textDisabled),
                ),
              ],
            ),
            Gap(8),

            // Header
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Leading
                  SizedBox(
                    width: 60, // Fixed width to maintain center alignment
                    child: widget.leading != null
                        ? widget.leading?.widget ??
                              SingleTapDetector(
                                child: Text(
                                  widget.leading?.title ?? 'Bỏ lọc',
                                  style: AppTextStyle.textBodyB5.copyWith(color: AppColors.textActivePrimary),
                                ),
                                onTap: () {
                                  setState(() {
                                    selectedIndexes.clear();
                                  });
                                  if (widget.shouldPop) {
                                    Navigator.pop(context);
                                  }
                                  Future.delayed(Durations.medium2, () => widget.leading?.onTap?.call());
                                },
                              )
                        : const SizedBox.shrink(),
                  ),

                  // Title
                  Expanded(
                    child: Text(
                      widget.title,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: AppTextStyle.textSubtitleS4.copyWith(color: AppColors.textPrimary),
                    ),
                  ),

                  // Trailing
                  SizedBox(
                    width: 60, // Fixed width to maintain center alignment
                    child: widget.isShowRightHeaderWidget
                        ? SingleTapDetector(
                            child: AppImage('Assets.icons.icClear', width: 20, height: 20),
                            onTap: () {
                              Navigator.pop(context);
                              widget.onPop?.call();
                            },
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
            // Search field
            if (widget.showSearch == true) ...[
              const Gap(12),
              AppTextFieldCustomWidget(
                controller: controller,
                hintText: widget.hintText ?? '',
                hintTextStyle: AppTextStyle.textCaptionC4.copyWith(color: NeutralColor.s300),
                labelTextStyle: AppTextStyle.textCaptionC4.copyWith(),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => FocusScope.of(context).unfocus(),
                onChanged: (text) => _searchKeyword(text.trim()),
                prefixIcon: AppImage(Assets.icons.icSearchNormal, width: 20, height: 20),
                showClear: true,
                onCleared: () {
                  controller.clear();
                  _searchKeyword(''); // Fix: call search with empty string
                },
                textFieldInputCustomColor: TextFieldInputCustomColor.custom(
                  fillColor: AppColors.buttonBackgroundDangerSecondary,
                ),
                icClear: AppImage(Assets.icons.icCloseCircle, width: 16, height: 16,color: AppColors.textTertiary,),
              ),
              Gap(24),
            ],
            // Content
            _buildContent(),

            if (viewInsetsBottom > 0) Gap(viewInsetsBottom / 3),
          ],
        ),
      ),
      bottomNavigationBar: widget.isShowButton == true ? _buildBottomButtons() : null,
    );
  }

  Widget _buildContent() {
    // Fix: Better empty state check
    if (listData.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppImage('Assets.images.imgNoData', width: 160, height: 160),
            Gap(8),
            Text(
              controller.text.isNotEmpty ? 'Không có kết quả!' : 'Không có dữ liệu!',
              style: AppTextStyle.textBodyB4,
            ),
          ],
        ),
      );
    }

    return Expanded(
      child: ListView.separated(
        controller: scrollController,
        shrinkWrap: true,
        itemCount: listData.length,
        separatorBuilder: (context, index) => const SizedBox(height: 4),
        itemBuilder: (context, index) {
          final item = listData[index];
          // Fix: Get correct original index
          final originalIndex = listDataOriginal.indexOf(item);
          final isSelected = selectedIndexes.contains(originalIndex);

          return GestureDetector(
            onTap: () => _onItemTap(item, originalIndex),
            child: Container(
              height: 40, // Increased from 36 for better touch target
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: isSelected ? AppColors.buttonBackgroundTertiary : Colors.transparent,
              ),
              child: Row(
                children: [
                  // Radio button
                  if (!widget.showSearch && widget.isShowRadioButton) ...[
                    Icon(
                      isSelected ? Icons.radio_button_on : Icons.radio_button_off,
                      size: 20,
                      color: isSelected ? PrimaryColor.s700 : NeutralColor.s200,
                    ),
                    const SizedBox(width: 8),
                  ] else
                    const Gap(16),

                  // Content
                  widget.isShowCheckBox
                      ? Expanded(
                          child: AppCheckBox(
                            onChanged: (value) => _onCheckBoxChanged(item, originalIndex, value),
                            title: widget.builder(item),
                            value: isSelected,
                            tileStyle: AppTextStyle.textCaptionC5.copyWith(
                              color: isSelected ? AppColors.textActivePrimary : AppColors.textPrimary,
                              height: 0,
                            ),
                          ),
                        )
                      : Expanded(
                          child: Center(
                            child: Text(
                              widget.builder(item),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.textBodyB4.copyWith(
                                color: _getItemTextColor(item, originalIndex),
                                height: 0,
                              ),
                            ),
                          ),
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: widget.paddingButton ?? const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 32),
      decoration: BoxDecoration(
        color: BaseColor.white,
        boxShadow: [BoxShadow(color: AppColors.bgSecondary, blurRadius: 3)],
      ),
      child: Row(
        children: [
          if (widget.isShowButtonCancel) ...[
            Expanded(
              child: AppButton.text(
                title: 'Huỷ',
                appButtonSize: AppButtonSize.medium(),
                appButtonColor: AppButtonColor.custom(
                  backgroundColor: NeutralColor.s100,
                  contentColor: NeutralColor.s900,
                ),
                onPress: () => Navigator.of(context).pop(),
              ),
            ),
            const Gap(8),
          ],
          Expanded(
            child: AppButton.text(
              title: selectedIndexes.isEmpty ? 'Đồng ý' : 'Đồng ý (${selectedIndexes.length})', // Show count
              appButtonSize: AppButtonSize.medium(),
              appButtonColor: AppButtonColor.custom(backgroundColor: PrimaryColor.s700, contentColor: Colors.white),
              onPress: () {
                widget.onSelect(List.from(selectedIndexes)); // Create copy
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getItemTextColor(T item, int originalIndex) {
    final isExternallySelected = widget.isItemSelected?.call(item) ?? false;
    final isInternallySelected = selectedIndexes.contains(originalIndex);

    return (isExternallySelected || isInternallySelected) ? AppColors.textActivePrimary : NeutralColor.s400;
  }

  void _onItemTap(T item, int originalIndex) {
    if (originalIndex == -1) return; // Safety check

    setState(() {
      if (selectedIndexes.contains(originalIndex)) {
        selectedIndexes.remove(originalIndex);
      } else {
        if (widget.isSingleChoice) {
          selectedIndexes.clear();
        }
        selectedIndexes.add(originalIndex);
      }
    });

    // Auto submit if button is hidden
    if (widget.isShowButton == false) {
      widget.onSelect(List.from(selectedIndexes));
      Navigator.of(context).pop();
    }
  }

  void _onCheckBoxChanged(T item, int originalIndex, bool value) {
    if (originalIndex == -1) return; // Safety check

    setState(() {
      if (value) {
        if (!selectedIndexes.contains(originalIndex)) {
          if (widget.isSingleChoice) {
            selectedIndexes.clear();
          }
          selectedIndexes.add(originalIndex);
        }
      } else {
        selectedIndexes.remove(originalIndex);
      }
    });

    // Auto submit if button is hidden
    if (widget.isShowButton == false) {
      widget.onSelect(List.from(selectedIndexes));
      Navigator.of(context).pop();
    }
  }

  void _searchKeyword(String query) {
    setState(() {
      if (query.isEmpty) {
        listData = List.from(listDataOriginal);
      } else {
        listData = listDataOriginal
            .where((item) => widget.builder(item).toLowerCase().contains(query.convertVNtoText().toLowerCase()))
            .toList();
      }
    });
  }
}
