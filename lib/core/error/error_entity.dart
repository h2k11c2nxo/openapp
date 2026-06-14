import 'package:dio/dio.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:mp_driverplus_app/core/error/error_code.dart';

/// Base error entity
class ErrorEntity implements Exception {
  final String message;
  final String? key;
  final String? title;
  final bool isShow;

  ErrorEntity({required this.message, this.key, this.title, this.isShow = true});

  @override
  String toString() => '$runtimeType: $message';
}

/// Null pointer error
class NullPointerErrorEntity extends ErrorEntity {
  NullPointerErrorEntity() : super(message: 'Trường không thể null');
}

/// Unknown error fallback
class UnknownError extends ErrorEntity {
  UnknownError() : super(message: 'Đã xảy ra lỗi không xác định');
}

/// Validation error (for inline validation)
class ValidationError extends ErrorEntity {
  final ValidationErrorType type;

  ValidationError({required this.type}) : super(message: type.toString());
}

enum ValidationErrorType {
  canNotEmpty;

  const ValidationErrorType([this.needConfirm = false]);

  final bool needConfirm;

  @override
  String toString() {
    return switch (this) {
      canNotEmpty => 'Không thể null',
    };
  }
}

/// Server error for REST / GraphQL
class ServerError extends ErrorEntity {
  final ServerErrorType? type;
  final String? errorCode;

  ServerError({required super.message, this.type, super.key, this.errorCode, super.title});

  /// Factory for Dio (REST)
  factory ServerError.fromDioException(DioException error) {
    final statusCode = error.response?.statusCode;
    final type = ServerErrorType.fromCode(statusCode);

    if (type.shouldUseServerMessage) {
      final serverMessage = error.response?.data?['message']?.toString();
      final key = error.response?.data?['key']?.toString();
      return ServerError(message: serverMessage ?? type.toString(), type: type, key: key);
    }

    final message = switch (error.type) {
      DioExceptionType.cancel => 'Yêu cầu đã bị hủy',
      DioExceptionType.connectionTimeout => 'Kết nối đến server bị timeout',
      DioExceptionType.receiveTimeout => 'Nhận phản hồi từ server bị timeout',
      DioExceptionType.sendTimeout => 'Gửi dữ liệu đến server bị timeout',
      DioExceptionType.connectionError => 'Vui lòng kiểm tra kết nối internet',
      DioExceptionType.badResponse => error.response?.data?['message']?.toString(),
      _ => error.message,
    };

    return ServerError(message: message ?? 'Lỗi server không xác định', type: type);
  }

  factory ServerError.fromOperationGraphQL(OperationException exception) {
    String? code;
    int? statusCode;

    if (exception.linkException is ServerException) {
      final serverException = exception.linkException as ServerException;
      final data = serverException.parsedResponse?.data;

      if (data != null) {
        final errorNode = data.values.firstWhere(
          (e) => e is Map && e['__typename'] == 'ErrorResponse',
          orElse: () => null,
        );

        if (errorNode != null && errorNode is Map<String, dynamic>) {
          code = errorNode['code'] as String?;
          statusCode = errorNode['statusCode'] as int?;
        }
      }
    }

    final errorCode = ErrorCodeExtension.parseErrorCode(code);

    return ServerError(
      message: errorCode?.tr() ?? 'Hệ thống đang nâng cấp, vui lòng thử lại sau',
      type: ServerErrorType.fromCode(statusCode),
      key: code,
      errorCode: code,
      title: errorCode?.titleTr() ?? 'Thông báo lỗi',
    );
  }

  factory ServerError.fromServerError(ServerError error) {
    final errorCode = ErrorCodeExtension.parseErrorCode(error.errorCode);

    return ServerError(
      message: errorCode?.tr() ?? 'Hệ thống đang nâng cấp, vui lòng thử lại sau',
      key: error.errorCode,
      errorCode: error.errorCode,
      title: errorCode?.titleTr() ?? 'Thông báo lỗi',
    );
  }
}

enum ServerErrorType {
  unknown(0),
  badRequest(400);

  const ServerErrorType(this.code);

  final int code;

  static ServerErrorType fromCode(int? code) {
    return ServerErrorType.values.firstWhere((element) => element.code == code, orElse: () => unknown);
  }

  bool get shouldUseServerMessage => this == ServerErrorType.badRequest;

  @override
  String toString() {
    return switch (this) {
      unknown => 'Lỗi server không xác định',
      badRequest => 'Yêu cầu không hợp lệ',
    };
  }
}
