import 'package:json_annotation/json_annotation.dart';

part 'base_list_data_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseListDataResponse<T> {
  final List<T>? data;
  final String? code;
  final String? message;
  final bool? success;

  BaseListDataResponse({this.data, this.code, this.message, this.success});

  factory BaseListDataResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$BaseListDataResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => _$BaseListDataResponseToJson(this, toJsonT);
}
