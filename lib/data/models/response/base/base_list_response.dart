import 'package:json_annotation/json_annotation.dart';
import 'package:mp_driverplus_app/data/models/response/base/base_page_info_response.dart';

part 'base_list_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BasePagingDataResponse<T> {
  final List<T>? content;
  final BasePageInfoResponse? pageInfo;

  BasePagingDataResponse({this.content, this.pageInfo});

  factory BasePagingDataResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$BasePagingDataResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) {
    return {'content': content?.map(toJsonT).toList(), 'pageInfo': pageInfo?.toJson()};
  }
}

@JsonSerializable(genericArgumentFactories: true)
class BaseListResponse<T> {
  final BasePagingDataResponse<T>? data;
  final String? code;
  final String? message;
  final bool? success;

  BaseListResponse(this.data, this.code, this.message, this.success);

  factory BaseListResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$BaseListResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) {
    return {'data': data?.toJson(toJsonT), 'code': code, 'message': message};
  }
}
