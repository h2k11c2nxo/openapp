import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/extensions/string_extensions.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';

class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  final bool showLeading;
  final VoidCallback? onBackPressed;
  final Widget? leading;
  final String? title;
  final Widget? titleWidget;
  final PreferredSizeWidget? bottom;
  final double toolbarHeight;
  final Color backgroundColor;
  final Widget? flexibleSpace;
  final List<Widget>? actions;
  final bool isCenterTitle;
  final bool showImageBackground;
  const AppBarCustom({
    super.key,
    this.showLeading = true,
    this.onBackPressed,
    this.leading,
    this.title,
    this.titleWidget,
    this.bottom,
    this.toolbarHeight = kToolbarHeight,
    this.backgroundColor = BaseColor.white,
    this.flexibleSpace,
    this.actions,
    this.isCenterTitle = true,
    this.showImageBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: showLeading
          ? IconButton(
              onPressed: onBackPressed ?? () => Navigator.pop(context),
              icon: leading ?? AppImage(Assets.icons.icArrowLeft, height: 20, color: AppColors.textPrimary),
            )
          : const SizedBox.shrink(),
      automaticallyImplyLeading: false,
      title: _title,
      leadingWidth: showLeading ? null : 0,
      centerTitle: isCenterTitle,
      bottom: bottom,
      toolbarHeight: toolbarHeight,
      backgroundColor: backgroundColor,
      surfaceTintColor: BaseColor.white,
      flexibleSpace: showImageBackground
          ? Stack(
             children: [
               Positioned.fill(
                 child: Image.asset(
                   Assets.images.imgTopBar.path, // Thêm ảnh nền
                   fit: BoxFit.cover,
                 ),
               ),
             ],
            )
          : null,
      actions: actions,
    );
  }

  Widget? get _title {
    if (titleWidget != null) return titleWidget;
    if (title.isNotNullOrEmpty) {
      return Text(title!, style: AppTextStyle.textSubtitleS4, textAlign: TextAlign.center);
    }
    return null;
  }

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight + (bottom?.preferredSize.height ?? 0));
}
