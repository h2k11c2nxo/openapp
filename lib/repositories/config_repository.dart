import 'package:mp_driverplus_app/models/entities/response/config/province_entity.dart';

abstract class ConfigRepository {
  Future<List<ProvinceEntity>> getProvince();
}
