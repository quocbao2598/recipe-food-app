// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListResponseImpl _$$ListResponseImplFromJson(Map<String, dynamic> json) =>
    _$ListResponseImpl(
      meals: (json['meals'] as List<dynamic>?)
          ?.map((e) => ListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ListResponseImplToJson(_$ListResponseImpl instance) =>
    <String, dynamic>{
      'meals': instance.meals,
    };

_$ListItemImpl _$$ListItemImplFromJson(Map<String, dynamic> json) =>
    _$ListItemImpl(
      category: json['strCategory'] as String?,
      area: json['strArea'] as String?,
      ingredient: json['strIngredient'] as String?,
    );

Map<String, dynamic> _$$ListItemImplToJson(_$ListItemImpl instance) =>
    <String, dynamic>{
      'strCategory': instance.category,
      'strArea': instance.area,
      'strIngredient': instance.ingredient,
    };
