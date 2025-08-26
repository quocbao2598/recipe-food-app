// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SearchEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) searchMeals,
    required TResult Function(String letter) searchByFirstLetter,
    required TResult Function(String query) getSuggestions,
    required TResult Function() clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? searchMeals,
    TResult? Function(String letter)? searchByFirstLetter,
    TResult? Function(String query)? getSuggestions,
    TResult? Function()? clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? searchMeals,
    TResult Function(String letter)? searchByFirstLetter,
    TResult Function(String query)? getSuggestions,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchMeals value) searchMeals,
    required TResult Function(SearchByFirstLetter value) searchByFirstLetter,
    required TResult Function(GetSuggestions value) getSuggestions,
    required TResult Function(ClearSearch value) clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchMeals value)? searchMeals,
    TResult? Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult? Function(GetSuggestions value)? getSuggestions,
    TResult? Function(ClearSearch value)? clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchMeals value)? searchMeals,
    TResult Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult Function(GetSuggestions value)? getSuggestions,
    TResult Function(ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchEventCopyWith<$Res> {
  factory $SearchEventCopyWith(
          SearchEvent value, $Res Function(SearchEvent) then) =
      _$SearchEventCopyWithImpl<$Res, SearchEvent>;
}

/// @nodoc
class _$SearchEventCopyWithImpl<$Res, $Val extends SearchEvent>
    implements $SearchEventCopyWith<$Res> {
  _$SearchEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SearchMealsImplCopyWith<$Res> {
  factory _$$SearchMealsImplCopyWith(
          _$SearchMealsImpl value, $Res Function(_$SearchMealsImpl) then) =
      __$$SearchMealsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$SearchMealsImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$SearchMealsImpl>
    implements _$$SearchMealsImplCopyWith<$Res> {
  __$$SearchMealsImplCopyWithImpl(
      _$SearchMealsImpl _value, $Res Function(_$SearchMealsImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
  }) {
    return _then(_$SearchMealsImpl(
      null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchMealsImpl implements SearchMeals {
  const _$SearchMealsImpl(this.query);

  @override
  final String query;

  @override
  String toString() {
    return 'SearchEvent.searchMeals(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchMealsImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchMealsImplCopyWith<_$SearchMealsImpl> get copyWith =>
      __$$SearchMealsImplCopyWithImpl<_$SearchMealsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) searchMeals,
    required TResult Function(String letter) searchByFirstLetter,
    required TResult Function(String query) getSuggestions,
    required TResult Function() clearSearch,
  }) {
    return searchMeals(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? searchMeals,
    TResult? Function(String letter)? searchByFirstLetter,
    TResult? Function(String query)? getSuggestions,
    TResult? Function()? clearSearch,
  }) {
    return searchMeals?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? searchMeals,
    TResult Function(String letter)? searchByFirstLetter,
    TResult Function(String query)? getSuggestions,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (searchMeals != null) {
      return searchMeals(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchMeals value) searchMeals,
    required TResult Function(SearchByFirstLetter value) searchByFirstLetter,
    required TResult Function(GetSuggestions value) getSuggestions,
    required TResult Function(ClearSearch value) clearSearch,
  }) {
    return searchMeals(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchMeals value)? searchMeals,
    TResult? Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult? Function(GetSuggestions value)? getSuggestions,
    TResult? Function(ClearSearch value)? clearSearch,
  }) {
    return searchMeals?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchMeals value)? searchMeals,
    TResult Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult Function(GetSuggestions value)? getSuggestions,
    TResult Function(ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (searchMeals != null) {
      return searchMeals(this);
    }
    return orElse();
  }
}

abstract class SearchMeals implements SearchEvent {
  const factory SearchMeals(final String query) = _$SearchMealsImpl;

  String get query;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchMealsImplCopyWith<_$SearchMealsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchByFirstLetterImplCopyWith<$Res> {
  factory _$$SearchByFirstLetterImplCopyWith(_$SearchByFirstLetterImpl value,
          $Res Function(_$SearchByFirstLetterImpl) then) =
      __$$SearchByFirstLetterImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String letter});
}

/// @nodoc
class __$$SearchByFirstLetterImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$SearchByFirstLetterImpl>
    implements _$$SearchByFirstLetterImplCopyWith<$Res> {
  __$$SearchByFirstLetterImplCopyWithImpl(_$SearchByFirstLetterImpl _value,
      $Res Function(_$SearchByFirstLetterImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? letter = null,
  }) {
    return _then(_$SearchByFirstLetterImpl(
      null == letter
          ? _value.letter
          : letter // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchByFirstLetterImpl implements SearchByFirstLetter {
  const _$SearchByFirstLetterImpl(this.letter);

  @override
  final String letter;

  @override
  String toString() {
    return 'SearchEvent.searchByFirstLetter(letter: $letter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchByFirstLetterImpl &&
            (identical(other.letter, letter) || other.letter == letter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, letter);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchByFirstLetterImplCopyWith<_$SearchByFirstLetterImpl> get copyWith =>
      __$$SearchByFirstLetterImplCopyWithImpl<_$SearchByFirstLetterImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) searchMeals,
    required TResult Function(String letter) searchByFirstLetter,
    required TResult Function(String query) getSuggestions,
    required TResult Function() clearSearch,
  }) {
    return searchByFirstLetter(letter);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? searchMeals,
    TResult? Function(String letter)? searchByFirstLetter,
    TResult? Function(String query)? getSuggestions,
    TResult? Function()? clearSearch,
  }) {
    return searchByFirstLetter?.call(letter);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? searchMeals,
    TResult Function(String letter)? searchByFirstLetter,
    TResult Function(String query)? getSuggestions,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (searchByFirstLetter != null) {
      return searchByFirstLetter(letter);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchMeals value) searchMeals,
    required TResult Function(SearchByFirstLetter value) searchByFirstLetter,
    required TResult Function(GetSuggestions value) getSuggestions,
    required TResult Function(ClearSearch value) clearSearch,
  }) {
    return searchByFirstLetter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchMeals value)? searchMeals,
    TResult? Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult? Function(GetSuggestions value)? getSuggestions,
    TResult? Function(ClearSearch value)? clearSearch,
  }) {
    return searchByFirstLetter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchMeals value)? searchMeals,
    TResult Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult Function(GetSuggestions value)? getSuggestions,
    TResult Function(ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (searchByFirstLetter != null) {
      return searchByFirstLetter(this);
    }
    return orElse();
  }
}

abstract class SearchByFirstLetter implements SearchEvent {
  const factory SearchByFirstLetter(final String letter) =
      _$SearchByFirstLetterImpl;

  String get letter;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchByFirstLetterImplCopyWith<_$SearchByFirstLetterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetSuggestionsImplCopyWith<$Res> {
  factory _$$GetSuggestionsImplCopyWith(_$GetSuggestionsImpl value,
          $Res Function(_$GetSuggestionsImpl) then) =
      __$$GetSuggestionsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$GetSuggestionsImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$GetSuggestionsImpl>
    implements _$$GetSuggestionsImplCopyWith<$Res> {
  __$$GetSuggestionsImplCopyWithImpl(
      _$GetSuggestionsImpl _value, $Res Function(_$GetSuggestionsImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
  }) {
    return _then(_$GetSuggestionsImpl(
      null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetSuggestionsImpl implements GetSuggestions {
  const _$GetSuggestionsImpl(this.query);

  @override
  final String query;

  @override
  String toString() {
    return 'SearchEvent.getSuggestions(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetSuggestionsImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetSuggestionsImplCopyWith<_$GetSuggestionsImpl> get copyWith =>
      __$$GetSuggestionsImplCopyWithImpl<_$GetSuggestionsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) searchMeals,
    required TResult Function(String letter) searchByFirstLetter,
    required TResult Function(String query) getSuggestions,
    required TResult Function() clearSearch,
  }) {
    return getSuggestions(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? searchMeals,
    TResult? Function(String letter)? searchByFirstLetter,
    TResult? Function(String query)? getSuggestions,
    TResult? Function()? clearSearch,
  }) {
    return getSuggestions?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? searchMeals,
    TResult Function(String letter)? searchByFirstLetter,
    TResult Function(String query)? getSuggestions,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (getSuggestions != null) {
      return getSuggestions(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchMeals value) searchMeals,
    required TResult Function(SearchByFirstLetter value) searchByFirstLetter,
    required TResult Function(GetSuggestions value) getSuggestions,
    required TResult Function(ClearSearch value) clearSearch,
  }) {
    return getSuggestions(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchMeals value)? searchMeals,
    TResult? Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult? Function(GetSuggestions value)? getSuggestions,
    TResult? Function(ClearSearch value)? clearSearch,
  }) {
    return getSuggestions?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchMeals value)? searchMeals,
    TResult Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult Function(GetSuggestions value)? getSuggestions,
    TResult Function(ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (getSuggestions != null) {
      return getSuggestions(this);
    }
    return orElse();
  }
}

abstract class GetSuggestions implements SearchEvent {
  const factory GetSuggestions(final String query) = _$GetSuggestionsImpl;

  String get query;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetSuggestionsImplCopyWith<_$GetSuggestionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearSearchImplCopyWith<$Res> {
  factory _$$ClearSearchImplCopyWith(
          _$ClearSearchImpl value, $Res Function(_$ClearSearchImpl) then) =
      __$$ClearSearchImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearSearchImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$ClearSearchImpl>
    implements _$$ClearSearchImplCopyWith<$Res> {
  __$$ClearSearchImplCopyWithImpl(
      _$ClearSearchImpl _value, $Res Function(_$ClearSearchImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearSearchImpl implements ClearSearch {
  const _$ClearSearchImpl();

  @override
  String toString() {
    return 'SearchEvent.clearSearch()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearSearchImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) searchMeals,
    required TResult Function(String letter) searchByFirstLetter,
    required TResult Function(String query) getSuggestions,
    required TResult Function() clearSearch,
  }) {
    return clearSearch();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? searchMeals,
    TResult? Function(String letter)? searchByFirstLetter,
    TResult? Function(String query)? getSuggestions,
    TResult? Function()? clearSearch,
  }) {
    return clearSearch?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? searchMeals,
    TResult Function(String letter)? searchByFirstLetter,
    TResult Function(String query)? getSuggestions,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (clearSearch != null) {
      return clearSearch();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchMeals value) searchMeals,
    required TResult Function(SearchByFirstLetter value) searchByFirstLetter,
    required TResult Function(GetSuggestions value) getSuggestions,
    required TResult Function(ClearSearch value) clearSearch,
  }) {
    return clearSearch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchMeals value)? searchMeals,
    TResult? Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult? Function(GetSuggestions value)? getSuggestions,
    TResult? Function(ClearSearch value)? clearSearch,
  }) {
    return clearSearch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchMeals value)? searchMeals,
    TResult Function(SearchByFirstLetter value)? searchByFirstLetter,
    TResult Function(GetSuggestions value)? getSuggestions,
    TResult Function(ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (clearSearch != null) {
      return clearSearch(this);
    }
    return orElse();
  }
}

abstract class ClearSearch implements SearchEvent {
  const factory ClearSearch() = _$ClearSearchImpl;
}

/// @nodoc
mixin _$SearchState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Meal> meals) loaded,
    required TResult Function(List<String> suggestions) suggestionsLoaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Meal> meals)? loaded,
    TResult? Function(List<String> suggestions)? suggestionsLoaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Meal> meals)? loaded,
    TResult Function(List<String> suggestions)? suggestionsLoaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SuggestionsLoaded value) suggestionsLoaded,
    required TResult Function(SearchError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult? Function(SearchError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchStateCopyWith<$Res> {
  factory $SearchStateCopyWith(
          SearchState value, $Res Function(SearchState) then) =
      _$SearchStateCopyWithImpl<$Res, SearchState>;
}

/// @nodoc
class _$SearchStateCopyWithImpl<$Res, $Val extends SearchState>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SearchInitialImplCopyWith<$Res> {
  factory _$$SearchInitialImplCopyWith(
          _$SearchInitialImpl value, $Res Function(_$SearchInitialImpl) then) =
      __$$SearchInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SearchInitialImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchInitialImpl>
    implements _$$SearchInitialImplCopyWith<$Res> {
  __$$SearchInitialImplCopyWithImpl(
      _$SearchInitialImpl _value, $Res Function(_$SearchInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SearchInitialImpl implements SearchInitial {
  const _$SearchInitialImpl();

  @override
  String toString() {
    return 'SearchState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SearchInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Meal> meals) loaded,
    required TResult Function(List<String> suggestions) suggestionsLoaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Meal> meals)? loaded,
    TResult? Function(List<String> suggestions)? suggestionsLoaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Meal> meals)? loaded,
    TResult Function(List<String> suggestions)? suggestionsLoaded,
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
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SuggestionsLoaded value) suggestionsLoaded,
    required TResult Function(SearchError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult? Function(SearchError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class SearchInitial implements SearchState {
  const factory SearchInitial() = _$SearchInitialImpl;
}

/// @nodoc
abstract class _$$SearchLoadingImplCopyWith<$Res> {
  factory _$$SearchLoadingImplCopyWith(
          _$SearchLoadingImpl value, $Res Function(_$SearchLoadingImpl) then) =
      __$$SearchLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SearchLoadingImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchLoadingImpl>
    implements _$$SearchLoadingImplCopyWith<$Res> {
  __$$SearchLoadingImplCopyWithImpl(
      _$SearchLoadingImpl _value, $Res Function(_$SearchLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SearchLoadingImpl implements SearchLoading {
  const _$SearchLoadingImpl();

  @override
  String toString() {
    return 'SearchState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SearchLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Meal> meals) loaded,
    required TResult Function(List<String> suggestions) suggestionsLoaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Meal> meals)? loaded,
    TResult? Function(List<String> suggestions)? suggestionsLoaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Meal> meals)? loaded,
    TResult Function(List<String> suggestions)? suggestionsLoaded,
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
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SuggestionsLoaded value) suggestionsLoaded,
    required TResult Function(SearchError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult? Function(SearchError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class SearchLoading implements SearchState {
  const factory SearchLoading() = _$SearchLoadingImpl;
}

/// @nodoc
abstract class _$$SearchLoadedImplCopyWith<$Res> {
  factory _$$SearchLoadedImplCopyWith(
          _$SearchLoadedImpl value, $Res Function(_$SearchLoadedImpl) then) =
      __$$SearchLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Meal> meals});
}

/// @nodoc
class __$$SearchLoadedImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchLoadedImpl>
    implements _$$SearchLoadedImplCopyWith<$Res> {
  __$$SearchLoadedImplCopyWithImpl(
      _$SearchLoadedImpl _value, $Res Function(_$SearchLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meals = null,
  }) {
    return _then(_$SearchLoadedImpl(
      null == meals
          ? _value._meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<Meal>,
    ));
  }
}

/// @nodoc

class _$SearchLoadedImpl implements SearchLoaded {
  const _$SearchLoadedImpl(final List<Meal> meals) : _meals = meals;

  final List<Meal> _meals;
  @override
  List<Meal> get meals {
    if (_meals is EqualUnmodifiableListView) return _meals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_meals);
  }

  @override
  String toString() {
    return 'SearchState.loaded(meals: $meals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchLoadedImpl &&
            const DeepCollectionEquality().equals(other._meals, _meals));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_meals));

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchLoadedImplCopyWith<_$SearchLoadedImpl> get copyWith =>
      __$$SearchLoadedImplCopyWithImpl<_$SearchLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Meal> meals) loaded,
    required TResult Function(List<String> suggestions) suggestionsLoaded,
    required TResult Function(String message) error,
  }) {
    return loaded(meals);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Meal> meals)? loaded,
    TResult? Function(List<String> suggestions)? suggestionsLoaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(meals);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Meal> meals)? loaded,
    TResult Function(List<String> suggestions)? suggestionsLoaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(meals);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SuggestionsLoaded value) suggestionsLoaded,
    required TResult Function(SearchError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult? Function(SearchError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class SearchLoaded implements SearchState {
  const factory SearchLoaded(final List<Meal> meals) = _$SearchLoadedImpl;

  List<Meal> get meals;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchLoadedImplCopyWith<_$SearchLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuggestionsLoadedImplCopyWith<$Res> {
  factory _$$SuggestionsLoadedImplCopyWith(_$SuggestionsLoadedImpl value,
          $Res Function(_$SuggestionsLoadedImpl) then) =
      __$$SuggestionsLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<String> suggestions});
}

/// @nodoc
class __$$SuggestionsLoadedImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SuggestionsLoadedImpl>
    implements _$$SuggestionsLoadedImplCopyWith<$Res> {
  __$$SuggestionsLoadedImplCopyWithImpl(_$SuggestionsLoadedImpl _value,
      $Res Function(_$SuggestionsLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? suggestions = null,
  }) {
    return _then(_$SuggestionsLoadedImpl(
      null == suggestions
          ? _value._suggestions
          : suggestions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$SuggestionsLoadedImpl implements SuggestionsLoaded {
  const _$SuggestionsLoadedImpl(final List<String> suggestions)
      : _suggestions = suggestions;

  final List<String> _suggestions;
  @override
  List<String> get suggestions {
    if (_suggestions is EqualUnmodifiableListView) return _suggestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestions);
  }

  @override
  String toString() {
    return 'SearchState.suggestionsLoaded(suggestions: $suggestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuggestionsLoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._suggestions, _suggestions));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_suggestions));

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SuggestionsLoadedImplCopyWith<_$SuggestionsLoadedImpl> get copyWith =>
      __$$SuggestionsLoadedImplCopyWithImpl<_$SuggestionsLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Meal> meals) loaded,
    required TResult Function(List<String> suggestions) suggestionsLoaded,
    required TResult Function(String message) error,
  }) {
    return suggestionsLoaded(suggestions);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Meal> meals)? loaded,
    TResult? Function(List<String> suggestions)? suggestionsLoaded,
    TResult? Function(String message)? error,
  }) {
    return suggestionsLoaded?.call(suggestions);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Meal> meals)? loaded,
    TResult Function(List<String> suggestions)? suggestionsLoaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (suggestionsLoaded != null) {
      return suggestionsLoaded(suggestions);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SuggestionsLoaded value) suggestionsLoaded,
    required TResult Function(SearchError value) error,
  }) {
    return suggestionsLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult? Function(SearchError value)? error,
  }) {
    return suggestionsLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (suggestionsLoaded != null) {
      return suggestionsLoaded(this);
    }
    return orElse();
  }
}

abstract class SuggestionsLoaded implements SearchState {
  const factory SuggestionsLoaded(final List<String> suggestions) =
      _$SuggestionsLoadedImpl;

  List<String> get suggestions;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuggestionsLoadedImplCopyWith<_$SuggestionsLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchErrorImplCopyWith<$Res> {
  factory _$$SearchErrorImplCopyWith(
          _$SearchErrorImpl value, $Res Function(_$SearchErrorImpl) then) =
      __$$SearchErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$SearchErrorImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchErrorImpl>
    implements _$$SearchErrorImplCopyWith<$Res> {
  __$$SearchErrorImplCopyWithImpl(
      _$SearchErrorImpl _value, $Res Function(_$SearchErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$SearchErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchErrorImpl implements SearchError {
  const _$SearchErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'SearchState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchErrorImplCopyWith<_$SearchErrorImpl> get copyWith =>
      __$$SearchErrorImplCopyWithImpl<_$SearchErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Meal> meals) loaded,
    required TResult Function(List<String> suggestions) suggestionsLoaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Meal> meals)? loaded,
    TResult? Function(List<String> suggestions)? suggestionsLoaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Meal> meals)? loaded,
    TResult Function(List<String> suggestions)? suggestionsLoaded,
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
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SuggestionsLoaded value) suggestionsLoaded,
    required TResult Function(SearchError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult? Function(SearchError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SuggestionsLoaded value)? suggestionsLoaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class SearchError implements SearchState {
  const factory SearchError(final String message) = _$SearchErrorImpl;

  String get message;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchErrorImplCopyWith<_$SearchErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
