import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class DropdownMenuCustomData {
  final String? title;
  final String? url;

  DropdownMenuCustomData(this.title, this.url);
}

class DropdownMenuCustom extends StatelessWidget {
  final bool hasLastItem;
  final bool hasIcon;
  final double? width;
  final double? height;
  final double itemHeight;
  final List<DropdownMenuCustomData> list;
  final DropdownMenuCustomData? lastItem;
  final TextStyle? lastItemTextStyle;

  const DropdownMenuCustom({
    super.key,
    this.hasLastItem = false,
    this.hasIcon = false,
    this.width,
    this.height,
    this.itemHeight = 36,
    this.list = const [],
    this.lastItem,
    this.lastItemTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return list.isNotEmpty
        ? SizedBox(
            width: width ?? MediaQuery.sizeOf(context).width / 2,
            height: height ?? (itemHeight * (hasLastItem ? (list.length + 1) : list.length) + 10),
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return _buildItem(iconUrl: list[index].url, title: list[index].title);
                  },
                ),
                if (hasLastItem) ...[
                  const Divider(height: 1, color: AppColors.borderSecondary),
                  const Gap(4),
                  Expanded(
                    child: lastItem != null
                        ? _buildItem(
                            iconUrl: lastItem!.url,
                            title: lastItem!.title,
                            lastItemTextStyle: lastItemTextStyle,
                          )
                        : const SizedBox.shrink(),
                  ),
                  const Gap(4),
                ],
              ],
            ),
          )
        : const SizedBox.shrink();
  }

  Widget _buildItem({String? iconUrl, String? title, TextStyle? lastItemTextStyle}) {
    return Container(
      height: itemHeight,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          AppImage(iconUrl ?? '', width: 18, height: 18),
          const Gap(12),
          Expanded(
            child: Text(
              title ?? '',
              style: lastItemTextStyle ?? AppTextStyle.textCaptionC5,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
