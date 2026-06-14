import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/extensions/object_extensions.dart';

abstract class BaseViewModel<S extends BaseState> extends Cubit<S> {
  BaseViewModel(super.initialState);

  Future<T> launch<T>(
    Future<T> Function() future, {
    bool isShowLoading = true,
    Future<T> Function(Object? error, StackTrace? stackTrace)? onError,
  }) async {
    try {
      if (state.pageStatus != PageStatus.loaded) {
        emit(state.copyWith(pageStatus: PageStatus.loading) as S);
      } else {
        emit(state.copyWith(processing: true, errorEntity: null) as S);
      }
      return await future().then((value) {
        if (state.pageStatus != PageStatus.loaded) {
          emit(state.copyWith(pageStatus: PageStatus.loaded) as S);
        } else {
          emit(state.copyWith(processing: false) as S);
        }
        return value;
      });
    } catch (error, stackTrace) {
      if (state.pageStatus != PageStatus.loaded) {
        emit(state.copyWith(pageStatus: PageStatus.error) as S);
      } else {
        emit(state.copyWith(processing: false) as S);
      }
      onError?.call(error, stackTrace) ?? handleError(error, stackTrace);
      return Future.error(error, stackTrace);
    }
  }

  void handleError(Object? error, [StackTrace? stackTrace]) {
    if (state.errorEntity != null) return;
    final errorEntity = switch (error) {
      DioException() => ServerError.fromDioException(error),
      OperationException() => ServerError.fromOperationGraphQL(error),
      ServerError() => ServerError.fromServerError(error),
      _ => error?.as<ErrorEntity>() ?? UnknownError(),
    };

    emit(state.copyWith(errorEntity: errorEntity) as S);
  }

  Future<void> initData() async {}

  Future<void> retry() async {
    await initData();
  }
}
