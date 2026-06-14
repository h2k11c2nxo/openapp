import 'package:gql/ast.dart';
import 'package:gql/language.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:mp_driverplus_app/config/flavors/flavors.dart';
import 'package:mp_driverplus_app/core/constants/constants.dart';
import 'package:mp_driverplus_app/core/error/error_code.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/events/global_event.dart';
import 'package:mp_driverplus_app/core/logger/logger.dart';
import 'package:mp_driverplus_app/core/services/checker_service/app_check_internet_service.dart';
import 'package:mp_driverplus_app/core/services/graphql_service/base_document/base_document.dart';
import 'package:mp_driverplus_app/core/services/graphql_service/debug/debug_graphql_link.dart';
import 'package:mp_driverplus_app/core/storage/app_preferences.dart';

class GraphQLServiceBase {
  late GraphQLClient _client;
  final AppPreferences appPreferences;
  final GlobalEvent event;
  String? urlLink;

  /// Dùng để tránh nhiều request cùng refresh
  static Future<String?>? _refreshFuture;

  GraphQLServiceBase(this.appPreferences, this.event);

  /// Khởi tạo client GraphQL chính
  void initClient({required String url}) {
    urlLink = url;
    final accessToken = appPreferences.get(StorageKeys.keyIdToken);

    final httpLink = HttpLink(url, defaultHeaders: {'x-client-type': Constants.clientType});

    final authLink = AuthLink(
      getToken: () async {
        final token = accessToken;
        return token != null ? 'Bearer $token' : null;
      },
    );

    final debugLink = DebugGraphQLLink();
    final errorLink = ErrorLink();

    final link = debugLink.concat(errorLink).concat(authLink).concat(httpLink);

    _client = GraphQLClient(
      link: link,
      cache: GraphQLCache(store: HiveStore()),
      queryRequestTimeout: const Duration(seconds: 360),
    );
  }

  GraphQLClient get client => _client;

  /// Reset client khi đổi user hoặc sau khi refresh token
  Future<void> resetClient() async {
    try {
      _client.cache.store.reset();
      _client.link.dispose();
    } catch (_) {}
    initClient(url: urlLink ?? '');
  }

  Future<T> query<T>({
    required DocumentNode document,
    required Map<String, dynamic> variables,
    required String rootField,
    required T Function(Map<String, dynamic>) fromJson,
    bool ignoreExceptionIfDataNull = false,
  }) async {
    return _execute<T>(
      document: document,
      variables: variables,
      rootField: rootField,
      fromJson: fromJson,
      isMutation: false,
      ignoreExceptionIfDataNull: ignoreExceptionIfDataNull,
    );
  }

  Future<T> mutate<T>({
    required DocumentNode document,
    required Map<String, dynamic> variables,
    required String rootField,
    required T Function(Map<String, dynamic>) fromJson,
    Context? context,
    bool ignoreExceptionIfDataNull = false,
  }) async {
    return _execute<T>(
      document: document,
      variables: variables,
      rootField: rootField,
      fromJson: fromJson,
      isMutation: true,
      context: context,
      ignoreExceptionIfDataNull: ignoreExceptionIfDataNull,
    );
  }

  Future<T> _execute<T>({
    required DocumentNode document,
    required Map<String, dynamic> variables,
    required String rootField,
    Context? context,
    required T Function(Map<String, dynamic>) fromJson,
    required bool isMutation,
    bool ignoreExceptionIfDataNull = false,
    bool isRetry = false, // flag retry
  }) async {
    // if (await AppCheckInternetService.instance.hasDisconnected) {
    //   throw ErrorEntity(message: "No internet connection");
    // }
    logger.d({
      "REQUEST": {"DOCUMENT": printNode(document).split("\n"), "rootField": rootField, "variables": variables},
    });

    final options = isMutation
        ? MutationOptions(document: document, variables: variables, context: context)
        : QueryOptions(
            document: document,
            variables: variables,
            fetchPolicy: FetchPolicy.networkOnly,
            context: context,
          );

    final result = isMutation
        ? await client.mutate(options as MutationOptions)
        : await client.query(options as QueryOptions);

    return await _handleGraphQLResponse<T>(
      result: result,
      rootField: rootField,
      fromJson: fromJson,
      retry: () => _execute(
        document: document,
        variables: variables,
        rootField: rootField,
        fromJson: fromJson,
        isMutation: isMutation,
        ignoreExceptionIfDataNull: ignoreExceptionIfDataNull,
        isRetry: true,
      ),
      isRetry: isRetry,
    );
  }

  Future<T> _handleGraphQLResponse<T>({
    required QueryResult result,
    required String rootField,
    required T Function(Map<String, dynamic>) fromJson,
    required Future<T> Function() retry,
    bool ignoreExceptionIfDataNull = false,
    bool isRetry = false,
  }) async {
    if (result.hasException) {
      final ex = result.exception;
      logger.e("GraphQL exception", error: ex);

      // Xử lý Unauthorized từ linkException
      if (ex?.linkException is ServerException) {
        final serverEx = ex!.linkException as ServerException;
        final parsed = serverEx.parsedResponse;
        final responseData = parsed?.data;
        final response = parsed?.response;
        final message = responseData?[rootField]['message'] as String? ?? response?['message'] as String?;
        final code = responseData?[rootField]['code'] as String? ?? response?['code'] as String?;
        final statusCode = responseData?[rootField]['statusCode'] as int? ?? response?['statusCode'] as int?;
        if (message == 'Unauthorized' || statusCode == 401) {
          if (!isRetry) {
            final refreshed = await _refreshOrWait();
            if (refreshed != null) {
              return await retry();
            }
          }
          event.onLogoutReceived(true);
        }
        throw ServerError(message: message ?? "Unauthorized", errorCode: code);
      }
      throw result.exception!;
    }

    final data = result.data;
    logger.d({"RESPONSE": data});

    if ((data == null || data[rootField] == null) && !ignoreExceptionIfDataNull) {
      throw Exception("Empty or malformed data returned from GraphQL");
    }

    if (data == null) return Future.value();

    final root = data[rootField];

    // Handle ErrorResponse trong data
    if (root['__typename'] == 'ErrorResponse') {
      final errorCode = root['code'] as String?;
      final statusCode = root['statusCode'] as int?;
      logger.w("GraphQL ErrorResponse", error: root);

      if (statusCode == 401) {
        if (!isRetry) {
          final refreshed = await _refreshOrWait();
          if (refreshed != null) {
            return await retry();
          }
        }
        event.onLogoutReceived(true);
      }

      if (ErrorCode.iam028.equalsIgnoreCase(errorCode)) {
        if (appPreferences.get(StorageKeys.keyAccessToken) != null) {
          event.onLogoutReceived(true);
        }
      }

      throw ServerError(message: root['message'], errorCode: errorCode);
    }

    return fromJson(root);
  }

  /// Refresh token an toàn, chỉ gọi 1 lần
  Future<String?> _refreshOrWait() async {
    if (_refreshFuture != null) {
      logger.d('🔁 Waiting for another refresh...');
      return _refreshFuture;
    }

    final future = _handleRefreshToken();
    _refreshFuture = future;

    try {
      final result = await future;
      return result;
    } finally {
      _refreshFuture = null;
    }
  }

  /// Thực hiện refresh token thật
  Future<String?> _handleRefreshToken() async {
    final refreshToken = appPreferences.get(StorageKeys.keyRefreshToken);
    final accessToken = appPreferences.get(StorageKeys.keyAccessToken);
    if (refreshToken == null) return null;

    try {
      final httpLink = HttpLink(
        F.graphQLSSOUrl,
        defaultHeaders: {
          'x-client-type': Constants.clientType,
          if (accessToken != null) 'Authorization': 'Bearer $accessToken',
        },
      );
      final tempClient = GraphQLClient(link: httpLink, cache: GraphQLCache());

      final result = await tempClient.mutate(
        MutationOptions(
          document: gql(BaseDocument.refreshToken),
          variables: {
            "input": {"refreshToken": refreshToken},
          },
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      if (result.hasException) {
        logger.e("Refresh token exception", error: result.exception);
        return null;
      }
      final payload = result.data?['refreshToken'];
      if (payload == null) return null;
      final newIdToken = payload['idToken'] as String?;
      final newAccessToken = payload['accessToken'] as String?;
      final newRefreshToken = payload['refreshToken'] as String?;
      if (newIdToken != null) {
        await appPreferences.set(StorageKeys.keyIdToken, newRefreshToken);
      }
      if (newAccessToken != null) {
        await appPreferences.set(StorageKeys.keyAccessToken, newAccessToken);
      }
      if (newRefreshToken != null) {
        await appPreferences.set(StorageKeys.keyRefreshToken, newRefreshToken);
      }

      await resetClient();
      logger.d('✅ Token refreshed successfully');
      return newIdToken;
    } catch (e, s) {
      logger.e("❌ Refresh token failed", error: e, stackTrace: s);
      return null;
    }
  }
}
