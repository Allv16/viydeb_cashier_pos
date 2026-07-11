// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pagination _$PaginationFromJson(Map<String, dynamic> json) => _Pagination(
  totalCount: (json['TotalCount'] as num).toInt(),
  pageSize: (json['PageSize'] as num).toInt(),
  currentPage: (json['CurrentPage'] as num).toInt(),
  totalPages: (json['TotalPages'] as num).toInt(),
  hasNext: json['HasNext'] as bool,
  hasPrevious: json['HasPrevious'] as bool,
);

Map<String, dynamic> _$PaginationToJson(_Pagination instance) =>
    <String, dynamic>{
      'TotalCount': instance.totalCount,
      'PageSize': instance.pageSize,
      'CurrentPage': instance.currentPage,
      'TotalPages': instance.totalPages,
      'HasNext': instance.hasNext,
      'HasPrevious': instance.hasPrevious,
    };
