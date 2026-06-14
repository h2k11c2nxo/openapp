import 'package:json_annotation/json_annotation.dart';

part 'base_data_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseDataResponse<T> {
  final T? data;
  final String? code;
  final String? message;
  final bool? success;

  BaseDataResponse({this.data, this.code, this.message, this.success});

  factory BaseDataResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$BaseDataResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => _$BaseDataResponseToJson(this, toJsonT);
}
