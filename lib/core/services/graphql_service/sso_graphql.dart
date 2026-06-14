import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/config/flavors/flavors.dart';
import 'package:mp_driverplus_app/core/services/graphql_service/graphql_service_base.dart';

@LazySingleton()
class SsoGraphql extends GraphQLServiceBase {
  SsoGraphql(super.appPreferences, super.event) {
    initClient(url: F.graphQLSSOUrl);
  }
}
