import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/flavors/flavors.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import '../../../core/services/graphql_service/debug/graphql_debug_provider.dart';

class GraphQLDebugFloatingButton extends StatefulWidget {
  final VoidCallback onToggle;

  const GraphQLDebugFloatingButton({super.key, required this.onToggle});

  @override
  State<GraphQLDebugFloatingButton> createState() => _GraphQLDebugFloatingButtonState();
}

class _GraphQLDebugFloatingButtonState extends State<GraphQLDebugFloatingButton> {
  Offset position = const Offset(24, 100);
  late final GraphQLDebugProvider provider = getIt<GraphQLDebugProvider>();

  @override
  void initState() {
    super.initState();
    provider.visibleNotifier.addListener(_onVisibilityChanged);
  }

  void _onVisibilityChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    provider.visibleNotifier.removeListener(_onVisibilityChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (F.appFlavor != Flavor.sit && F.appFlavor != Flavor.dev) {
      return const SizedBox.shrink();
    }

    if (provider.isVisible) {
      return const SizedBox.shrink();
    }

    return ValueListenableBuilder<int>(
      valueListenable: provider.entriesNotifier,
      builder: (context, value, _) {
        return Positioned(
          left: position.dx,
          top: position.dy,
          child: GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                position += details.delta;
              });
            },
            onTap: widget.onToggle,
            child: FloatingActionButton(
              backgroundColor: Colors.lightGreen.withValues(alpha: 0.5),
              onPressed: widget.onToggle,
              shape: const CircleBorder(),
              elevation: 0,
              mini: true,
              child: Text(
                provider.entries.length.toString(),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        );
      },
    );
  }
}
