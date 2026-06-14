import 'package:json_annotation/json_annotation.dart';

part 'base_page_info_response.g.dart';

@JsonSerializable()
class BasePageInfoResponse {
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool first;
  final bool last;
  final bool hasNext;
  final bool hasPrevious;

  BasePageInfoResponse({
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.first,
    required this.last,
    required this.hasNext,
    required this.hasPrevious,
  });

  factory BasePageInfoResponse.fromJson(Map<String, dynamic> json) => _$BasePageInfoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BasePageInfoResponseToJson(this);
}
