import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:mp_driverplus_app/models/response/config/province_response.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';

@LazySingleton()
class ConfigLocalDatasource {
  const ConfigLocalDatasource();
  Future<List<ProvinceResponse>> getProvince() async{
    final jsonString =
    await rootBundle.loadString(Assets.data.provinceData);

    final list = jsonDecode(jsonString) as List;

    return list
        .map((e) => ProvinceResponse.fromJson(e))
        .toList();
  }
}
