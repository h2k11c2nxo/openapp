import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';

class AppButton extends StatelessWidget {
  final String? title;
  final Widget? child;
  final Widget? icon;
  final VoidCallback? onPress;

  final Alignment iconAlignment;
  final AppButtonSize appButtonSize;

  final AppButtonColor? appButtonColor;

  const AppButton._({
    super.key,
    this.title,
    this.child,
    this.icon,
    this.onPress,
    this.iconAlignment = Alignment.centerLeft,
    required this.appButtonSize,
    this.appButtonColor,
  });

  factory AppButton.text({
    Key? key,
    required String title,
    required AppButtonSize appButtonSize,
    AppButtonColor? appButtonColor,
    required VoidCallback? onPress,
  }) => AppButton._(
    appButtonSize: appButtonSize,
    appButtonColor: appButtonColor,
    title: title,
    onPress: onPress,
    key: key,
  );

  factory AppButton.icon({
    Key? key,
    required Widget icon,
    required AppButtonSize appButtonSize,
    AppButtonColor? appButtonColor,
    required VoidCallback? onPress,
  }) =>
      AppButton._(appButtonSize: appButtonSize, appButtonColor: appButtonColor, onPress: onPress, key: key, icon: icon);

  factory AppButton.textIcon({
    Key? key,
    required String title,
    required Widget icon,
    Alignment? iconAlignment,
    required AppButtonSize appButtonSize,
    AppButtonColor? appButtonColor,
    required VoidCallback? onPress,
  }) => AppButton._(
    icon: icon,
    title: title,
    iconAlignment: iconAlignment ?? Alignment.centerLeft,
    appButtonSize: appButtonSize,
    appButtonColor: appButtonColor,
    onPress: onPress,
    key: key,
  );

  factory AppButton.custom({
    Key? key,
    required Widget child,
    required AppButtonSize appButtonSize,
    AppButtonColor? appButtonColor,
    required VoidCallback? onPress,
  }) => AppButton._(
    appButtonSize: appButtonSize,
    appButtonColor: appButtonColor,
    onPress: onPress,
    key: key,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: appButtonSize.minHeight, child: _buildButton(context));
  }

  Widget _buildButton(BuildContext context) {
    if (title != null) {
      if (icon == null) {
        return TextButton(
          onPressed: onPress,
          style: _buildButtonStyle(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(title ?? '', textHeightBehavior: AppTextStyle.textHeightBehaviour),
          ),
        );
      }
      return TextButton(
        onPressed: onPress,
        style: _buildButtonStyle(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null && iconAlignment == Alignment.centerLeft) ...[
              Padding(padding: const EdgeInsets.all(1), child: icon),
              Gap(appButtonSize.contentSpacing.horizontal / 2),
            ],
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Text(title ?? '', textHeightBehavior: AppTextStyle.textHeightBehaviour),
            ),
            if (icon != null && iconAlignment == Alignment.centerRight) ...[
              Gap(appButtonSize.contentSpacing.horizontal / 2),
              Padding(padding: const EdgeInsets.all(1), child: icon),
            ],
          ],
        ),
      );
    } else if (child != null) {
      return TextButton(onPressed: onPress, style: _buildButtonStyle(), child: child!);
    }
    return IconButton(
      onPressed: onPress,
      icon: icon!,
      style: _buildButtonStyle().copyWith(
        padding: WidgetStatePropertyAll(appButtonSize.iconPadding),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(appButtonSize.borderRadius)),
        ),
      ),
    );
  }

  ButtonStyle _buildButtonStyle() {
    return ButtonStyle(
      textStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
        if (states.contains(WidgetState.disabled)) {
          return appButtonSize.titleTextStyle.copyWith(color: appButtonColor?.disabledContentColor);
        }

        return appButtonSize.titleTextStyle.copyWith(color: appButtonColor?.contentColor);
      }),
      backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.disabled)) {
          return appButtonColor?.disabledBackgroundColor;
        }

        return appButtonColor?.backgroundColor;
      }),
      overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.focused)) {
          return appButtonColor?.inkWellColor;
        } else if (states.contains(WidgetState.hovered)) {
          return appButtonColor?.hoverBackgroundColor;
        } else if (states.contains(WidgetState.disabled)) {
          return appButtonColor?.disabledBackgroundColor;
        }

        return appButtonColor?.backgroundColor;
      }),
      foregroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.disabled)) {
          return appButtonColor?.disabledContentColor;
        }

        return appButtonColor?.contentColor;
      }),
      minimumSize: WidgetStatePropertyAll(Size(0, appButtonSize.minHeight)),
      iconSize: WidgetStatePropertyAll(appButtonSize.iconBoxSize - 1),
      elevation: const WidgetStatePropertyAll(0),
      padding: WidgetStatePropertyAll(appButtonSize.padding),
      side: WidgetStateProperty.resolveWith<BorderSide?>((states) {
        if (states.contains(WidgetState.disabled)) {
          return appButtonColor != null ? BorderSide(color: appButtonColor!.disabledBorderColor) : null;
        }

        return appButtonColor != null ? BorderSide(color: appButtonColor!.borderColor) : null;
      }),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(appButtonSize.borderRadius)),
      ),
    );
  }
}

class AppButtonSize {
  final TextStyle titleTextStyle;
  final EdgeInsets padding;
  final EdgeInsets iconPadding;
  final double minHeight;
  final double iconBoxSize;
  final EdgeInsets contentSpacing;
  final double borderRadius;

  const AppButtonSize._({
    required this.titleTextStyle,
    required this.padding,
    required this.iconPadding,
    required this.minHeight,
    required this.iconBoxSize,
    required this.contentSpacing,
    required this.borderRadius,
  });

  factory AppButtonSize.xsNoPadding() => AppButtonSize._(
    titleTextStyle: AppTextStyle.textSubtitleS7,
    padding: const EdgeInsets.symmetric(vertical: 4),
    iconPadding: const EdgeInsets.all(4),
    minHeight: 26,
    iconBoxSize: 12,
    contentSpacing: const EdgeInsets.symmetric(horizontal: 4),
    borderRadius: 4,
  );

  factory AppButtonSize.xs() => AppButtonSize._(
    titleTextStyle: AppTextStyle.textSubtitleS7,
    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
    iconPadding: const EdgeInsets.all(4),
    minHeight: 26,
    iconBoxSize: 12,
    contentSpacing: const EdgeInsets.symmetric(horizontal: 4),
    borderRadius: 4,
  );

  factory AppButtonSize.small() => AppButtonSize._(
    titleTextStyle: AppTextStyle.textSubtitleS5,
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    iconPadding: const EdgeInsets.all(8),
    minHeight: 36,
    iconBoxSize: 16,
    contentSpacing: const EdgeInsets.symmetric(horizontal: 4),
    borderRadius: 8,
  );

  factory AppButtonSize.medium() => AppButtonSize._(
    titleTextStyle: AppTextStyle.textHeadingH4,
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    iconPadding: const EdgeInsets.all(12),
    minHeight: 48,
    iconBoxSize: 24,
    contentSpacing: const EdgeInsets.symmetric(horizontal: 8),
    borderRadius: 8,
  );

  factory AppButtonSize.large() => AppButtonSize._(
    titleTextStyle: AppTextStyle.textHeadingH3,
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
    iconPadding: const EdgeInsets.all(12),
    minHeight: 56,
    iconBoxSize: 24,
    contentSpacing: const EdgeInsets.symmetric(horizontal: 8),
    borderRadius: 8,
  );

  factory AppButtonSize.smallNoPadding() => AppButtonSize._(
    titleTextStyle: AppTextStyle.textSubtitleS5,
    padding: const EdgeInsets.symmetric(),
    iconPadding: const EdgeInsets.all(8),
    minHeight: 36,
    iconBoxSize: 16,
    contentSpacing: const EdgeInsets.symmetric(horizontal: 4),
    borderRadius: 4,
  );
}

class AppButtonColor {
  final Color contentColor;
  final Color backgroundColor;
  final Color inkWellColor;
  final Color borderColor;
  final Color disabledBorderColor;
  final Color disabledContentColor;
  final Color disabledBackgroundColor;
  final Color hoverBackgroundColor;

  const AppButtonColor._({
    required this.contentColor,
    required this.backgroundColor,
    required this.inkWellColor,
    required this.borderColor,
    required this.disabledBorderColor,
    required this.disabledContentColor,
    required this.disabledBackgroundColor,
    required this.hoverBackgroundColor,
  });

  factory AppButtonColor.primary() => const AppButtonColor._(
    backgroundColor: AppColors.buttonBackgroundPrimary,
    contentColor: AppColors.textWhite,
    disabledBackgroundColor: AppColors.bgPrimary,
    disabledContentColor: AppColors.textWhite,
    inkWellColor: Colors.transparent,
    borderColor: Colors.transparent,
    disabledBorderColor: Colors.transparent,
    hoverBackgroundColor: Colors.transparent,
  );

  factory AppButtonColor.custom({
    Key? key,
    required Color backgroundColor,
    required Color contentColor,
    Color disabledBackgroundColor = AppColors.bgPrimary,
    Color disabledContentColor = AppColors.textWhite,
    Color inkWellColor = Colors.transparent,
    Color borderColor = Colors.transparent,
    Color disabledBorderColor = Colors.transparent,
    Color hoverBackgroundColor = Colors.transparent,
  }) => AppButtonColor._(
    backgroundColor: backgroundColor,
    contentColor: contentColor,
    disabledBackgroundColor: disabledBackgroundColor,
    disabledContentColor: disabledContentColor,
    inkWellColor: inkWellColor,
    borderColor: borderColor,
    disabledBorderColor: disabledBorderColor,
    hoverBackgroundColor: hoverBackgroundColor,
  );
}
