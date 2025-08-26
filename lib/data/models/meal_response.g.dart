// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealResponseImpl _$$MealResponseImplFromJson(Map<String, dynamic> json) =>
    _$MealResponseImpl(
      meals: (json['meals'] as List<dynamic>?)
          ?.map((e) => Meal.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MealResponseImplToJson(_$MealResponseImpl instance) =>
    <String, dynamic>{
      'meals': instance.meals,
    };
