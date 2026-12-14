// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryData {

 List<ClinicalSystem> get systems; List<ExaminationSummary> get searchResults; ExaminationQuery get query;
/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<LibraryData> get copyWith => _$LibraryDataCopyWithImpl<LibraryData>(this as LibraryData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryData&&const DeepCollectionEquality().equals(other.systems, systems)&&const DeepCollectionEquality().equals(other.searchResults, searchResults)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(systems),const DeepCollectionEquality().hash(searchResults),query);

@override
String toString() {
  return 'LibraryData(systems: $systems, searchResults: $searchResults, query: $query)';
}


}

/// @nodoc
abstract mixin class $LibraryDataCopyWith<$Res>  {
  factory $LibraryDataCopyWith(LibraryData value, $Res Function(LibraryData) _then) = _$LibraryDataCopyWithImpl;
@useResult
$Res call({
 List<ClinicalSystem> systems, List<ExaminationSummary> searchResults, ExaminationQuery query
});


$ExaminationQueryCopyWith<$Res> get query;

}
/// @nodoc
class _$LibraryDataCopyWithImpl<$Res>
    implements $LibraryDataCopyWith<$Res> {
  _$LibraryDataCopyWithImpl(this._self, this._then);

  final LibraryData _self;
  final $Res Function(LibraryData) _then;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? systems = null,Object? searchResults = null,Object? query = null,}) {
  return _then(LibraryData(
systems: null == systems ? _self.systems : systems // ignore: cast_nullable_to_non_nullable
as List<ClinicalSystem>,searchResults: null == searchResults ? _self.searchResults : searchResults // ignore: cast_nullable_to_non_nullable
as List<ExaminationSummary>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as ExaminationQuery,
  ));
}
/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationQueryCopyWith<$Res> get query {
  
  return $ExaminationQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryData].
extension LibraryDataPatterns on LibraryData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryData value)  $default,){
final _that = this;
switch (_that) {
case _LibraryData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryData value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ClinicalSystem> systems,  List<ExaminationSummary> searchResults,  ExaminationQuery query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that.systems,_that.searchResults,_that.query);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ClinicalSystem> systems,  List<ExaminationSummary> searchResults,  ExaminationQuery query)  $default,) {final _that = this;
switch (_that) {
case _LibraryData():
return $default(_that.systems,_that.searchResults,_that.query);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ClinicalSystem> systems,  List<ExaminationSummary> searchResults,  ExaminationQuery query)?  $default,) {final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that.systems,_that.searchResults,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryData implements LibraryData {
  const _LibraryData({required  List<ClinicalSystem> systems, required  List<ExaminationSummary> searchResults, required this.query}): _systems = systems,_searchResults = searchResults;
  

 final  List<ClinicalSystem> _systems;
@override List<ClinicalSystem> get systems {
  if (_systems is EqualUnmodifiableListView) return _systems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_systems);
}

 final  List<ExaminationSummary> _searchResults;
@override List<ExaminationSummary> get searchResults {
  if (_searchResults is EqualUnmodifiableListView) return _searchResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchResults);
}

@override final  ExaminationQuery query;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryDataCopyWith<_LibraryData> get copyWith => __$LibraryDataCopyWithImpl<_LibraryData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryData&&const DeepCollectionEquality().equals(other._systems, _systems)&&const DeepCollectionEquality().equals(other._searchResults, _searchResults)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_systems),const DeepCollectionEquality().hash(_searchResults),query);

@override
String toString() {
  return 'LibraryData(systems: $systems, searchResults: $searchResults, query: $query)';
}


}

/// @nodoc
abstract mixin class _$LibraryDataCopyWith<$Res> implements $LibraryDataCopyWith<$Res> {
  factory _$LibraryDataCopyWith(_LibraryData value, $Res Function(_LibraryData) _then) = __$LibraryDataCopyWithImpl;
@override @useResult
$Res call({
 List<ClinicalSystem> systems, List<ExaminationSummary> searchResults, ExaminationQuery query
});


@override $ExaminationQueryCopyWith<$Res> get query;

}
/// @nodoc
class __$LibraryDataCopyWithImpl<$Res>
    implements _$LibraryDataCopyWith<$Res> {
  __$LibraryDataCopyWithImpl(this._self, this._then);

  final _LibraryData _self;
  final $Res Function(_LibraryData) _then;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? systems = null,Object? searchResults = null,Object? query = null,}) {
  return _then(_LibraryData(
systems: null == systems ? _self._systems : systems // ignore: cast_nullable_to_non_nullable
as List<ClinicalSystem>,searchResults: null == searchResults ? _self._searchResults : searchResults // ignore: cast_nullable_to_non_nullable
as List<ExaminationSummary>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as ExaminationQuery,
  ));
}

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationQueryCopyWith<$Res> get query {
  
  return $ExaminationQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}

// dart format on
