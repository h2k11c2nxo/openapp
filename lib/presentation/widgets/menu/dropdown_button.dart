import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/config/styles/app_shadows.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/menu/dropdown_menu.dart';

class DropDownButton extends StatefulWidget {
  final bool hasLastItem;
  final bool hasIcon;
  final double? width;
  final double? height;
  final double itemHeight;
  final List<DropdownMenuCustomData> list;
  final DropdownMenuCustomData? lastItem;
  final TextStyle? lastItemTextStyle;

  const DropDownButton({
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
  State<DropDownButton> createState() => _DropDownButtonState();
}

class _DropDownButtonState extends State<DropDownButton> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _animation = CurvedAnimation(parent: _animationController, curve: Curves.easeInOut);
  }

  void _toggleMenu() {
    if (_overlayEntry == null) {
      _showOverlay(context);
    } else {
      _hideOverlay();
    }
  }

  void _showOverlay(BuildContext context) {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    _animationController.forward();
  }

  void _hideOverlay() {
    _animationController.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) {
        return Positioned(
          width: MediaQuery.sizeOf(context).width / 2,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: const Offset(0, 40),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.bgBase,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.borderSecondary),
                boxShadow: AppShadow.menuBoxShadow,
              ),
              child: SizeTransition(
                sizeFactor: _animation,
                axisAlignment: -1.0,
                child: DropdownMenuCustom(
                  list: widget.list,
                  hasLastItem: widget.hasLastItem,
                  lastItem: widget.lastItem,
                  lastItemTextStyle: widget.lastItemTextStyle,
                  height: widget.height,
                  width: widget.width,
                  hasIcon: widget.hasIcon,
                  itemHeight: widget.itemHeight,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: AppButton.text(
        title: 'Dropdown',
        appButtonColor: AppButtonColor.primary(),
        appButtonSize: AppButtonSize.small(),
        onPress: _toggleMenu,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
