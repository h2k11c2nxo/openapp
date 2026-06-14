import 'dart:async';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:mp_driverplus_app/core/services/graphql_service/debug/graphql_debug_provider.dart';
import 'package:mp_driverplus_app/injection_container.dart';

class DebugGraphQLLink extends Link {
  DebugGraphQLLink();

  @override
  Stream<Response> request(Request request, [NextLink? forward]) {
    final debugProvider = getIt<GraphQLDebugProvider>();
    final operationName = request.variables.keys.firstOrNull ?? 'Unknown Operation';
    final controller = StreamController<Response>();
    final responseStream = forward!(request);

    responseStream.listen(
          (response) {
        debugProvider.addEntry(
          operationName,
          request.variables,
          response.response,
          response.data,
          response.errors,
        );
        controller.add(response);
      },
      onError: (error, stackTrace) {
        // Đẩy lỗi lên cho GraphQLClient xử lý tiếp
        controller.addError(error, stackTrace);

        // Log lỗi cho debug provider
        debugProvider.addEntry(
          operationName,
          request.variables,
          {},
          {},
          error.parsedResponse,
        );
      },
      onDone: () => controller.close(),
      cancelOnError: false,
    );

    return controller.stream;
  }
}
