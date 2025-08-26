// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MealDetailEvent {
  String get mealId => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String mealId) loadMealDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String mealId)? loadMealDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String mealId)? loadMealDetail,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadMealDetail value) loadMealDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadMealDetail value)? loadMealDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadMealDetail value)? loadMealDetail,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of MealDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealDetailEventCopyWith<MealDetailEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealDetailEventCopyWith<$Res> {
  factory $MealDetailEventCopyWith(
          MealDetailEvent value, $Res Function(MealDetailEvent) then) =
      _$MealDetailEventCopyWithImpl<$Res, MealDetailEvent>;
  @useResult
  $Res call({String mealId});
}

/// @nodoc
class _$MealDetailEventCopyWithImpl<$Res, $Val extends MealDetailEvent>
    implements $MealDetailEventCopyWith<$Res> {
  _$MealDetailEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealId = null,
  }) {
    return _then(_value.copyWith(
      mealId: null == mealId
          ? _value.mealId
          : mealId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadMealDetailImplCopyWith<$Res>
    implements $MealDetailEventCopyWith<$Res> {
  factory _$$LoadMealDetailImplCopyWith(_$LoadMealDetailImpl value,
          $Res Function(_$LoadMealDetailImpl) then) =
      __$$LoadMealDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String mealId});
}

/// @nodoc
class __$$LoadMealDetailImplCopyWithImpl<$Res>
    extends _$MealDetailEventCopyWithImpl<$Res, _$LoadMealDetailImpl>
    implements _$$LoadMealDetailImplCopyWith<$Res> {
  __$$LoadMealDetailImplCopyWithImpl(
      _$LoadMealDetailImpl _value, $Res Function(_$LoadMealDetailImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealId = null,
  }) {
    return _then(_$LoadMealDetailImpl(
      null == mealId
          ? _value.mealId
          : mealId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LoadMealDetailImpl implements LoadMealDetail {
  const _$LoadMealDetailImpl(this.mealId);

  @override
  final String mealId;

  @override
  String toString() {
    return 'MealDetailEvent.loadMealDetail(mealId: $mealId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadMealDetailImpl &&
            (identical(other.mealId, mealId) || other.mealId == mealId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mealId);

  /// Create a copy of MealDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadMealDetailImplCopyWith<_$LoadMealDetailImpl> get copyWith =>
      __$$LoadMealDetailImplCopyWithImpl<_$LoadMealDetailImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String mealId) loadMealDetail,
  }) {
    return loadMealDetail(mealId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String mealId)? loadMealDetail,
  }) {
    return loadMealDetail?.call(mealId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String mealId)? loadMealDetail,
    required TResult orElse(),
  }) {
    if (loadMealDetail != null) {
      return loadMealDetail(mealId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadMealDetail value) loadMealDetail,
  }) {
    return loadMealDetail(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadMealDetail value)? loadMealDetail,
  }) {
    return loadMealDetail?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadMealDetail value)? loadMealDetail,
    required TResult orElse(),
  }) {
    if (loadMealDetail != null) {
      return loadMealDetail(this);
    }
    return orElse();
  }
}

abstract class LoadMealDetail implements MealDetailEvent {
  const factory LoadMealDetail(final String mealId) = _$LoadMealDetailImpl;

  @override
  String get mealId;

  /// Create a copy of MealDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadMealDetailImplCopyWith<_$LoadMealDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MealDetailState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(Meal meal) loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(Meal meal)? loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(Meal meal)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MealDetailInitial value) initial,
    required TResult Function(MealDetailLoading value) loading,
    required TResult Function(MealDetailLoaded value) loaded,
    required TResult Function(MealDetailError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MealDetailInitial value)? initial,
    TResult? Function(MealDetailLoading value)? loading,
    TResult? Function(MealDetailLoaded value)? loaded,
    TResult? Function(MealDetailError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MealDetailInitial value)? initial,
    TResult Function(MealDetailLoading value)? loading,
    TResult Function(MealDetailLoaded value)? loaded,
    TResult Function(MealDetailError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealDetailStateCopyWith<$Res> {
  factory $MealDetailStateCopyWith(
          MealDetailState value, $Res Function(MealDetailState) then) =
      _$MealDetailStateCopyWithImpl<$Res, MealDetailState>;
}

/// @nodoc
class _$MealDetailStateCopyWithImpl<$Res, $Val extends MealDetailState>
    implements $MealDetailStateCopyWith<$Res> {
  _$MealDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$MealDetailInitialImplCopyWith<$Res> {
  factory _$$MealDetailInitialImplCopyWith(_$MealDetailInitialImpl value,
          $Res Function(_$MealDetailInitialImpl) then) =
      __$$MealDetailInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$MealDetailInitialImplCopyWithImpl<$Res>
    extends _$MealDetailStateCopyWithImpl<$Res, _$MealDetailInitialImpl>
    implements _$$MealDetailInitialImplCopyWith<$Res> {
  __$$MealDetailInitialImplCopyWithImpl(_$MealDetailInitialImpl _value,
      $Res Function(_$MealDetailInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$MealDetailInitialImpl implements MealDetailInitial {
  const _$MealDetailInitialImpl();

  @override
  String toString() {
    return 'MealDetailState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$MealDetailInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(Meal meal) loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(Meal meal)? loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(Meal meal)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MealDetailInitial value) initial,
    required TResult Function(MealDetailLoading value) loading,
    required TResult Function(MealDetailLoaded value) loaded,
    required TResult Function(MealDetailError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MealDetailInitial value)? initial,
    TResult? Function(MealDetailLoading value)? loading,
    TResult? Function(MealDetailLoaded value)? loaded,
    TResult? Function(MealDetailError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MealDetailInitial value)? initial,
    TResult Function(MealDetailLoading value)? loading,
    TResult Function(MealDetailLoaded value)? loaded,
    TResult Function(MealDetailError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class MealDetailInitial implements MealDetailState {
  const factory MealDetailInitial() = _$MealDetailInitialImpl;
}

/// @nodoc
abstract class _$$MealDetailLoadingImplCopyWith<$Res> {
  factory _$$MealDetailLoadingImplCopyWith(_$MealDetailLoadingImpl value,
          $Res Function(_$MealDetailLoadingImpl) then) =
      __$$MealDetailLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$MealDetailLoadingImplCopyWithImpl<$Res>
    extends _$MealDetailStateCopyWithImpl<$Res, _$MealDetailLoadingImpl>
    implements _$$MealDetailLoadingImplCopyWith<$Res> {
  __$$MealDetailLoadingImplCopyWithImpl(_$MealDetailLoadingImpl _value,
      $Res Function(_$MealDetailLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$MealDetailLoadingImpl implements MealDetailLoading {
  const _$MealDetailLoadingImpl();

  @override
  String toString() {
    return 'MealDetailState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$MealDetailLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(Meal meal) loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(Meal meal)? loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(Meal meal)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MealDetailInitial value) initial,
    required TResult Function(MealDetailLoading value) loading,
    required TResult Function(MealDetailLoaded value) loaded,
    required TResult Function(MealDetailError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MealDetailInitial value)? initial,
    TResult? Function(MealDetailLoading value)? loading,
    TResult? Function(MealDetailLoaded value)? loaded,
    TResult? Function(MealDetailError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MealDetailInitial value)? initial,
    TResult Function(MealDetailLoading value)? loading,
    TResult Function(MealDetailLoaded value)? loaded,
    TResult Function(MealDetailError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class MealDetailLoading implements MealDetailState {
  const factory MealDetailLoading() = _$MealDetailLoadingImpl;
}

/// @nodoc
abstract class _$$MealDetailLoadedImplCopyWith<$Res> {
  factory _$$MealDetailLoadedImplCopyWith(_$MealDetailLoadedImpl value,
          $Res Function(_$MealDetailLoadedImpl) then) =
      __$$MealDetailLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Meal meal});

  $MealCopyWith<$Res> get meal;
}

/// @nodoc
class __$$MealDetailLoadedImplCopyWithImpl<$Res>
    extends _$MealDetailStateCopyWithImpl<$Res, _$MealDetailLoadedImpl>
    implements _$$MealDetailLoadedImplCopyWith<$Res> {
  __$$MealDetailLoadedImplCopyWithImpl(_$MealDetailLoadedImpl _value,
      $Res Function(_$MealDetailLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meal = null,
  }) {
    return _then(_$MealDetailLoadedImpl(
      null == meal
          ? _value.meal
          : meal // ignore: cast_nullable_to_non_nullable
              as Meal,
    ));
  }

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MealCopyWith<$Res> get meal {
    return $MealCopyWith<$Res>(_value.meal, (value) {
      return _then(_value.copyWith(meal: value));
    });
  }
}

/// @nodoc

class _$MealDetailLoadedImpl implements MealDetailLoaded {
  const _$MealDetailLoadedImpl(this.meal);

  @override
  final Meal meal;

  @override
  String toString() {
    return 'MealDetailState.loaded(meal: $meal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealDetailLoadedImpl &&
            (identical(other.meal, meal) || other.meal == meal));
  }

  @override
  int get hashCode => Object.hash(runtimeType, meal);

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealDetailLoadedImplCopyWith<_$MealDetailLoadedImpl> get copyWith =>
      __$$MealDetailLoadedImplCopyWithImpl<_$MealDetailLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(Meal meal) loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(meal);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(Meal meal)? loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(meal);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(Meal meal)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(meal);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MealDetailInitial value) initial,
    required TResult Function(MealDetailLoading value) loading,
    required TResult Function(MealDetailLoaded value) loaded,
    required TResult Function(MealDetailError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MealDetailInitial value)? initial,
    TResult? Function(MealDetailLoading value)? loading,
    TResult? Function(MealDetailLoaded value)? loaded,
    TResult? Function(MealDetailError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MealDetailInitial value)? initial,
    TResult Function(MealDetailLoading value)? loading,
    TResult Function(MealDetailLoaded value)? loaded,
    TResult Function(MealDetailError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class MealDetailLoaded implements MealDetailState {
  const factory MealDetailLoaded(final Meal meal) = _$MealDetailLoadedImpl;

  Meal get meal;

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealDetailLoadedImplCopyWith<_$MealDetailLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MealDetailErrorImplCopyWith<$Res> {
  factory _$$MealDetailErrorImplCopyWith(_$MealDetailErrorImpl value,
          $Res Function(_$MealDetailErrorImpl) then) =
      __$$MealDetailErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$MealDetailErrorImplCopyWithImpl<$Res>
    extends _$MealDetailStateCopyWithImpl<$Res, _$MealDetailErrorImpl>
    implements _$$MealDetailErrorImplCopyWith<$Res> {
  __$$MealDetailErrorImplCopyWithImpl(
      _$MealDetailErrorImpl _value, $Res Function(_$MealDetailErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$MealDetailErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$MealDetailErrorImpl implements MealDetailError {
  const _$MealDetailErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'MealDetailState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealDetailErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealDetailErrorImplCopyWith<_$MealDetailErrorImpl> get copyWith =>
      __$$MealDetailErrorImplCopyWithImpl<_$MealDetailErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(Meal meal) loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(Meal meal)? loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(Meal meal)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MealDetailInitial value) initial,
    required TResult Function(MealDetailLoading value) loading,
    required TResult Function(MealDetailLoaded value) loaded,
    required TResult Function(MealDetailError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MealDetailInitial value)? initial,
    TResult? Function(MealDetailLoading value)? loading,
    TResult? Function(MealDetailLoaded value)? loaded,
    TResult? Function(MealDetailError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MealDetailInitial value)? initial,
    TResult Function(MealDetailLoading value)? loading,
    TResult Function(MealDetailLoaded value)? loaded,
    TResult Function(MealDetailError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class MealDetailError implements MealDetailState {
  const factory MealDetailError(final String message) = _$MealDetailErrorImpl;

  String get message;

  /// Create a copy of MealDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealDetailErrorImplCopyWith<_$MealDetailErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
