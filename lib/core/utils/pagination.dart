import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination.freezed.dart';
part 'pagination.g.dart';

@freezed
abstract class Pagination with _$Pagination {
  factory Pagination({
    @JsonKey(name: 'TotalCount') required int totalCount,
    @JsonKey(name: 'PageSize') required int pageSize,
    @JsonKey(name: 'CurrentPage') required int currentPage,
    @JsonKey(name: 'TotalPages') required int totalPages,
    @JsonKey(name: 'HasNext') required bool hasNext,
    @JsonKey(name: 'HasPrevious') required bool hasPrevious,
  }) = _Pagination;

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  factory Pagination.fromHeader(Map<String, List<String>> headers) {
    final jsonString = headers['x-pagination']!.first; // Extract first value

    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;

    return Pagination.fromJson(jsonMap);
  }
}
