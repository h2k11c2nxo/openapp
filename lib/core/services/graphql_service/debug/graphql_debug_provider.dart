import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GraphQLDebugProvider {
  final List<GraphQLDebugEntry> _entries = [];

  /// Notify khi có entry mới hoặc clear
  final ValueNotifier<int> entriesNotifier = ValueNotifier<int>(0);

  /// Notify khi thay đổi trạng thái visible
  final ValueNotifier<bool> visibleNotifier = ValueNotifier<bool>(false);

  bool get isVisible => visibleNotifier.value;

  List<GraphQLDebugEntry> get entries => List.unmodifiable(_entries);

  void addEntry(
      String operation,
      dynamic query,
      Map<String, dynamic> variables,
      dynamic data,
      dynamic error,
      ) {
    _entries.insert(
      0,
      GraphQLDebugEntry(
        operation: operation,
        query: query,
        variables: variables,
        data: data,
        error: error,
        time: DateTime.now(),
      ),
    );
    entriesNotifier.value++; // notify UI refresh
  }

  void clear() {
    _entries.clear();
    entriesNotifier.value++; // notify UI refresh
  }

  void showOverlay() {
    visibleNotifier.value = true;
  }

  void hideOverlay() {
    visibleNotifier.value = false;
  }

  void toggleOverlay() {
    visibleNotifier.value = !visibleNotifier.value;
  }
}

class GraphQLDebugEntry {
  final String operation;
  final dynamic query;
  final Map<String, dynamic> variables;
  final dynamic data;
  final dynamic error;
  final DateTime time;

  GraphQLDebugEntry({
    required this.operation,
    required this.query,
    required this.variables,
    required this.data,
    required this.error,
    required this.time,
  });

  @override
  String toString() {
    return '[${time.toIso8601String()}] $operation\n$query\nVariables: $variables\nData: $data\nError: $error';
  }
}
