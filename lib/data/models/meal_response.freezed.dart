// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MealResponse _$MealResponseFromJson(Map<String, dynamic> json) {
  return _MealResponse.fromJson(json);
}

/// @nodoc
mixin _$MealResponse {
  @JsonKey(name: 'meals')
  List<Meal>? get meals => throw _privateConstructorUsedError;

  /// Serializes this MealResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealResponseCopyWith<MealResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealResponseCopyWith<$Res> {
  factory $MealResponseCopyWith(
          MealResponse value, $Res Function(MealResponse) then) =
      _$MealResponseCopyWithImpl<$Res, MealResponse>;
  @useResult
  $Res call({@JsonKey(name: 'meals') List<Meal>? meals});
}

/// @nodoc
class _$MealResponseCopyWithImpl<$Res, $Val extends MealResponse>
    implements $MealResponseCopyWith<$Res> {
  _$MealResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meals = freezed,
  }) {
    return _then(_value.copyWith(
      meals: freezed == meals
          ? _value.meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<Meal>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealResponseImplCopyWith<$Res>
    implements $MealResponseCopyWith<$Res> {
  factory _$$MealResponseImplCopyWith(
          _$MealResponseImpl value, $Res Function(_$MealResponseImpl) then) =
      __$$MealResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'meals') List<Meal>? meals});
}

/// @nodoc
class __$$MealResponseImplCopyWithImpl<$Res>
    extends _$MealResponseCopyWithImpl<$Res, _$MealResponseImpl>
    implements _$$MealResponseImplCopyWith<$Res> {
  __$$MealResponseImplCopyWithImpl(
      _$MealResponseImpl _value, $Res Function(_$MealResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meals = freezed,
  }) {
    return _then(_$MealResponseImpl(
      meals: freezed == meals
          ? _value._meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<Meal>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealResponseImpl implements _MealResponse {
  const _$MealResponseImpl({@JsonKey(name: 'meals') final List<Meal>? meals})
      : _meals = meals;

  factory _$MealResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealResponseImplFromJson(json);

  final List<Meal>? _meals;
  @override
  @JsonKey(name: 'meals')
  List<Meal>? get meals {
    final value = _meals;
    if (value == null) return null;
    if (_meals is EqualUnmodifiableListView) return _meals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MealResponse(meals: $meals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealResponseImpl &&
            const DeepCollectionEquality().equals(other._meals, _meals));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_meals));

  /// Create a copy of MealResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealResponseImplCopyWith<_$MealResponseImpl> get copyWith =>
      __$$MealResponseImplCopyWithImpl<_$MealResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealResponseImplToJson(
      this,
    );
  }
}

abstract class _MealResponse implements MealResponse {
  const factory _MealResponse(
      {@JsonKey(name: 'meals') final List<Meal>? meals}) = _$MealResponseImpl;

  factory _MealResponse.fromJson(Map<String, dynamic> json) =
      _$MealResponseImpl.fromJson;

  @override
  @JsonKey(name: 'meals')
  List<Meal>? get meals;

  /// Create a copy of MealResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealResponseImplCopyWith<_$MealResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
