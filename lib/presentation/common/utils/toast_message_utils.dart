
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_shadows.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/core/enums/app_message_type.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:toastification/toastification.dart';


class ToastMessageUtils {
  ToastMessageUtils._();

  static final List<ToastificationItem> _activeToasts = [];
  static const int _maxToasts = 1;
  static const int _duration = 3;

  static void _manageToastQueue(ToastificationItem newToast) {
    _activeToasts.add(newToast);

    while (_activeToasts.length > _maxToasts) {
      final oldestToast = _activeToasts.removeAt(0);
      toastification.dismiss(oldestToast);
    }
  }

  static void _removeFromQueue(ToastificationItem toast) {
    _activeToasts.remove(toast);
  }

  static void showOnMessageGlobal(
    AppMessageType appMessageType,
    String? title,
    String content, {
    bool isSingleLine = false,
    bool useBgColor = false,
    Widget? icon,
  }) {
    final toast = toastification.showCustom(
      builder: (context, holder) => _SwipeToastWidget(
        onSwiped: () {
          toastification.dismiss(holder);
          _removeFromQueue(holder);
        },
        child: Center(
          child: Container(
            width: isSingleLine ? null : double.infinity,
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: useBgColor ? getBgColor(appMessageType) : AppColors.bgBase,
              borderRadius: BorderRadius.circular(8),
              boxShadow: AppShadow.menuBoxShadow,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                icon ?? _buildImage(appMessageType),
                Gap(8),
                isSingleLine
                    ? Text(
                        content,
                        style: AppTextStyle.textCaptionC5.copyWith(color: getTextColor(appMessageType)),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                      )
                    : Expanded(
                        child: Column(
                          spacing: 4,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title ?? _getDefaultText(appMessageType),
                              style: AppTextStyle.textSubtitleS5.copyWith(color: getTextColor(appMessageType)),
                              textAlign: TextAlign.start,
                            ),
                            Text(
                              content,
                              style: AppTextStyle.textCaptionC7.copyWith(color: AppColors.textTertiary),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
      context: appNavigation.navigatorKey.currentContext,
      autoCloseDuration: const Duration(seconds: _duration),
      alignment: Alignment.topCenter,
      animationBuilder: (context, animation, alignment, child) {
        return Center(
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: child),
        );
      },
      callbacks: ToastificationCallbacks(
        onDismissed: (toastItem) => _removeFromQueue(toastItem),
        onCloseButtonTap: (toastItem) => _removeFromQueue(toastItem),
        onAutoCompleteCompleted: (toastItem) => _removeFromQueue(toastItem),
      ),
    );

    _manageToastQueue(toast);
  }

  static void showOnMessage(AppMessageType appMessageType, {String? message}) {
    final contentWidget = Text(
      message ?? "",
      style: AppTextStyle.textBodyB5.copyWith(color: getTextColor(appMessageType)),
      overflow: TextOverflow.ellipsis,
      maxLines: 3,
      textAlign: TextAlign.center,
    );

    final toast = toastification.showCustom(
      builder: (context, holder) => _SwipeToastWidget(
        onSwiped: () {
          toastification.dismiss(holder);
          _removeFromQueue(holder);
        },
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(color: getBgColor(appMessageType), borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Flexible(child: contentWidget)],
            ),
          ),
        ),
      ),
      context: appNavigation.navigatorKey.currentContext,
      autoCloseDuration: const Duration(seconds: _duration),
      alignment: Alignment.topCenter,
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(opacity: animation, alwaysIncludeSemantics: true, child: child);
      },
      callbacks: ToastificationCallbacks(
        onDismissed: (toastItem) => _removeFromQueue(toastItem),
        onCloseButtonTap: (toastItem) => _removeFromQueue(toastItem),
        onAutoCompleteCompleted: (toastItem) => _removeFromQueue(toastItem),
      ),
    );

    _manageToastQueue(toast);
  }

  static void showOnMessageWithIcon(String icon, {String? message}) {
    final contentWidget = Text(
      message ?? "",
      style: AppTextStyle.textSubtitleS5,
      overflow: TextOverflow.ellipsis,
      maxLines: 3,
      textAlign: TextAlign.center,
    );

    final toast = toastification.showCustom(
      builder: (context, holder) => _SwipeToastWidget(
        onSwiped: () {
          toastification.dismiss(holder);
          _removeFromQueue(holder);
        },
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(color: BaseColor.white, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(icon, width: 24, height: 24),
                Gap(8),
                Flexible(child: contentWidget),
              ],
            ),
          ),
        ),
      ),
      context: appNavigation.navigatorKey.currentContext,
      autoCloseDuration: const Duration(seconds: _duration),
      alignment: Alignment.topCenter,
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(opacity: animation, alwaysIncludeSemantics: true, child: child);
      },
      callbacks: ToastificationCallbacks(
        onDismissed: (toastItem) => _removeFromQueue(toastItem),
        onCloseButtonTap: (toastItem) => _removeFromQueue(toastItem),
        onAutoCompleteCompleted: (toastItem) => _removeFromQueue(toastItem),
      ),
    );

    _manageToastQueue(toast);
  }

  // Thêm method để clear tất cả toast
  static void clearAllToasts() {
    for (final toast in _activeToasts) {
      toastification.dismiss(toast);
    }
    _activeToasts.clear();
  }

  static Widget _buildImage(AppMessageType type) {
    if (type == AppMessageType.success) {
      return Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(9999), color: AppColors.bgSuccess),
        child: Image.asset(getIcon(type), height: 24, width: 24, color: AppColors.textSuccess),
      );
    }

    return Image.asset(getIcon(type), height: 24, width: 24);
  }

  static ToastificationType toastMessageType(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return ToastificationType.success;
      case AppMessageType.error:
        return ToastificationType.error;
      case AppMessageType.warning:
        return ToastificationType.warning;
      case AppMessageType.errorCustom:
        return ToastificationType.error;
    }
  }

  static String _getDefaultText(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return 'Thành công !';
      case AppMessageType.error:
      case AppMessageType.errorCustom:
        return 'Thất bại !';
      case AppMessageType.warning:
        return 'Cảnh báo !';
    }
  }

  static Color getBgColor(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return AppColors.bgSuccess;
      case AppMessageType.error:
      case AppMessageType.warning:
        return AppColors.bgError;
      case AppMessageType.errorCustom:
        return AppColors.bgError;
    }
  }

  static Color getTextColor(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return AppColors.textSuccess;
      case AppMessageType.error:
      case AppMessageType.warning:
        return AppColors.textError;
      case AppMessageType.errorCustom:
        return AppColors.textError;
    }
  }

  static String getIcon(AppMessageType appMessageType) {
    switch (appMessageType) {
      case AppMessageType.success:
        return Assets.icons.icTickCircle.path;
      case AppMessageType.error:
      case AppMessageType.warning:
      case AppMessageType.errorCustom:
        return Assets.icons.icError.path;
    }
  }
}

// Widget riêng để handle swipe gesture với animation
class _SwipeToastWidget extends StatefulWidget {
  final Widget child;
  final VoidCallback onSwiped;

  const _SwipeToastWidget({required this.child, required this.onSwiped});

  @override
  State<_SwipeToastWidget> createState() => _SwipeToastWidgetState();
}

class _SwipeToastWidgetState extends State<_SwipeToastWidget> with SingleTickerProviderStateMixin {
  late AnimationController _resetController;

  double _dragX = 0.0;
  double _dragY = 0.0;

  bool _isDragging = false;
  bool _isDismissed = false;

  late double _screenWidth;
  late double _screenHeight;

  @override
  void initState() {
    super.initState();
    _resetController = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
  }

  @override
  void dispose() {
    _resetController.dispose();
    super.dispose();
  }

  void _resetPosition() async {
    if (_isDismissed) return;

    final resetAnimation = Tween<Offset>(
      begin: Offset(_dragX, _dragY),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _resetController, curve: Curves.easeOut));

    resetAnimation.addListener(() {
      if (_isDismissed) return;
      setState(() {
        _dragX = resetAnimation.value.dx;
        _dragY = resetAnimation.value.dy;
      });
    });

    _resetController.reset();
    await _resetController.forward();

    if (!_isDismissed) {
      setState(() {
        _isDragging = false;
        _dragX = 0.0;
        _dragY = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    _screenWidth = MediaQuery.of(context).size.width;
    _screenHeight = MediaQuery.of(context).size.height;

    // Nếu đã dismiss thì return empty
    if (_isDismissed) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onHorizontalDragStart: (details) {
        if (_isDismissed) return;
        setState(() {
          _isDragging = true;
        });
      },
      onHorizontalDragUpdate: (details) {
        if (_isDragging && !_isDismissed) {
          setState(() {
            _dragX += details.delta.dx;
            // Giới hạn drag trong khoảng hợp lý
            _dragX = _dragX.clamp(-_screenWidth * 1.2, _screenWidth * 1.2);
          });
        }
      },
      onHorizontalDragEnd: (details) {
        if (!_isDragging || _isDismissed) return;

        final threshold = _screenWidth * 0.25; // 25% màn hình
        final velocity = details.primaryVelocity ?? 0;

        // Kiểm tra có đủ điều kiện để dismiss không
        if (_dragX.abs() > threshold || velocity.abs() > 400) {
          // DISMISS NGAY LẬP TỨC - không animation
          setState(() {
            _isDismissed = true;
          });

          // Gọi callback để remove khỏi toast system
          widget.onSwiped();
        } else {
          // Reset về vị trí ban đầu
          _resetPosition();
        }
      },
      onVerticalDragStart: (_) {
        if (_isDismissed) return;
        _isDragging = true;
      },
      onVerticalDragUpdate: (details) {
        if (!_isDismissed) {
          setState(() {
            _dragY += details.delta.dy;
            if (_dragY > 0) _dragY = 0; // chỉ cho vuốt lên
          });
        }
      },
      onVerticalDragEnd: (_) {
        if (_dragY.abs() > 60) {
          // dismiss theo hướng kéo lên
          setState(() => _isDismissed = true);
          widget.onSwiped();
        } else {
          // trở lại bình thường
          _resetPosition();
        }
      },
      child: Transform.translate(
        offset: Offset(_dragX, _dragY),
        child: Opacity(
          opacity: _isDragging
              ? (1.0 -
              ((_dragX.abs() / (_screenWidth * 0.8)) +
                  (_dragY.abs() / (_screenHeight * 0.1))) /
                  2)
              .clamp(0.2, 1.0)
              : 1.0,
          child: widget.child,
        ),
      ),
    );
  }
}
