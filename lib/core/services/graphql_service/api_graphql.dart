import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/config/flavors/flavors.dart';
import 'package:mp_driverplus_app/core/services/graphql_service/graphql_service_base.dart';

@LazySingleton()
class ApiGraphql extends GraphQLServiceBase {
  ApiGraphql(super.appPreferences, super.event) {
    initClient(url: F.graphQLUrl);
  }
}
