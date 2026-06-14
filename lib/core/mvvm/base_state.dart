import 'package:mp_driverplus_app/core/error/error_entity.dart';

abstract class BaseState with StateMixin {
  BaseState({
    required this.pageStatus,
    required this.processing,
    required this.errorEntity,
  });

  final PageStatus pageStatus;
  final bool processing;
  final ErrorEntity? errorEntity;
}

enum PageStatus { initial, loading, loaded, error }

mixin StateMixin<S> {
  S get copyWith;
}
