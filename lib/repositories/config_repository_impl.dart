import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/data/datasources/config/config_local_datasource.dart';
import 'package:mp_driverplus_app/models/entities/response/config/province_entity.dart';
import 'package:mp_driverplus_app/repositories/config_repository.dart';

@LazySingleton(as: ConfigRepository)
class ConfigRepositoryImpl extends ConfigRepository {
  final ConfigLocalDatasource _datasource;
  ConfigRepositoryImpl(this._datasource);
  @override
  Future<List<ProvinceEntity>> getProvince() async {
    final result = await _datasource.getProvince();
    return result.map((e) => e.toEntity()).toList();
  }
}
