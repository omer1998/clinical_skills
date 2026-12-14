// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clinical_signs_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClinicalSignsListData {

 List<ClinicalSignSummary> get signs; String get searchQuery;
/// Create a copy of ClinicalSignsListData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClinicalSignsListDataCopyWith<ClinicalSignsListData> get copyWith => _$ClinicalSignsListDataCopyWithImpl<ClinicalSignsListData>(this as ClinicalSignsListData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClinicalSignsListData&&const DeepCollectionEquality().equals(other.signs, signs)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(signs),searchQuery);

@override
String toString() {
  return 'ClinicalSignsListData(signs: $signs, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class $ClinicalSignsListDataCopyWith<$Res>  {
  factory $ClinicalSignsListDataCopyWith(ClinicalSignsListData value, $Res Function(ClinicalSignsListData) _then) = _$ClinicalSignsListDataCopyWithImpl;
@useResult
$Res call({
 List<ClinicalSignSummary> signs, String searchQuery
});




}
/// @nodoc
class _$ClinicalSignsListDataCopyWithImpl<$Res>
    implements $ClinicalSignsListDataCopyWith<$Res> {
  _$ClinicalSignsListDataCopyWithImpl(this._self, this._then);

  final ClinicalSignsListData _self;
  final $Res Function(ClinicalSignsListData) _then;

/// Create a copy of ClinicalSignsListData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signs = null,Object? searchQuery = null,}) {
  return _then(ClinicalSignsListData(
signs: null == signs ? _self.signs : signs // ignore: cast_nullable_to_non_nullable
as List<ClinicalSignSummary>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClinicalSignsListData].
extension ClinicalSignsListDataPatterns on ClinicalSignsListData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClinicalSignsListData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClinicalSignsListData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClinicalSignsListData value)  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignsListData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClinicalSignsListData value)?  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignsListData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ClinicalSignSummary> signs,  String searchQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClinicalSignsListData() when $default != null:
return $default(_that.signs,_that.searchQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ClinicalSignSummary> signs,  String searchQuery)  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignsListData():
return $default(_that.signs,_that.searchQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ClinicalSignSummary> signs,  String searchQuery)?  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignsListData() when $default != null:
return $default(_that.signs,_that.searchQuery);case _:
  return null;

}
}

}

/// @nodoc


class _ClinicalSignsListData implements ClinicalSignsListData {
  const _ClinicalSignsListData({required  List<ClinicalSignSummary> signs, required this.searchQuery}): _signs = signs;
  

 final  List<ClinicalSignSummary> _signs;
@override List<ClinicalSignSummary> get signs {
  if (_signs is EqualUnmodifiableListView) return _signs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_signs);
}

@override final  String searchQuery;

/// Create a copy of ClinicalSignsListData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClinicalSignsListDataCopyWith<_ClinicalSignsListData> get copyWith => __$ClinicalSignsListDataCopyWithImpl<_ClinicalSignsListData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClinicalSignsListData&&const DeepCollectionEquality().equals(other._signs, _signs)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_signs),searchQuery);

@override
String toString() {
  return 'ClinicalSignsListData(signs: $signs, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class _$ClinicalSignsListDataCopyWith<$Res> implements $ClinicalSignsListDataCopyWith<$Res> {
  factory _$ClinicalSignsListDataCopyWith(_ClinicalSignsListData value, $Res Function(_ClinicalSignsListData) _then) = __$ClinicalSignsListDataCopyWithImpl;
@override @useResult
$Res call({
 List<ClinicalSignSummary> signs, String searchQuery
});




}
/// @nodoc
class __$ClinicalSignsListDataCopyWithImpl<$Res>
    implements _$ClinicalSignsListDataCopyWith<$Res> {
  __$ClinicalSignsListDataCopyWithImpl(this._self, this._then);

  final _ClinicalSignsListData _self;
  final $Res Function(_ClinicalSignsListData) _then;

/// Create a copy of ClinicalSignsListData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signs = null,Object? searchQuery = null,}) {
  return _then(_ClinicalSignsListData(
signs: null == signs ? _self._signs : signs // ignore: cast_nullable_to_non_nullable
as List<ClinicalSignSummary>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
