// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaginationModelImpl<T> _$$PaginationModelImplFromJson<T extends Object>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    $checkedCreate(
      r'_$PaginationModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PaginationModelImpl<T>(
          data: $checkedConvert(
              'data', (v) => (v as List<dynamic>).map(fromJsonT).toList()),
        );
        return val;
      },
    );

Map<String, dynamic> _$$PaginationModelImplToJson<T extends Object>(
  _$PaginationModelImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'data': instance.data.map(toJsonT).toList(),
    };
