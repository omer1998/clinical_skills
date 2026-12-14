// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clinical_system.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClinicalSystem {

 String get id; String get name; String get summary; String get iconKey; int get examinationCount; DateTime? get lastUpdatedAt;
/// Create a copy of ClinicalSystem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClinicalSystemCopyWith<ClinicalSystem> get copyWith => _$ClinicalSystemCopyWithImpl<ClinicalSystem>(this as ClinicalSystem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClinicalSystem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.examinationCount, examinationCount) || other.examinationCount == examinationCount)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,summary,iconKey,examinationCount,lastUpdatedAt);

@override
String toString() {
  return 'ClinicalSystem(id: $id, name: $name, summary: $summary, iconKey: $iconKey, examinationCount: $examinationCount, lastUpdatedAt: $lastUpdatedAt)';
}


}

/// @nodoc
abstract mixin class $ClinicalSystemCopyWith<$Res>  {
  factory $ClinicalSystemCopyWith(ClinicalSystem value, $Res Function(ClinicalSystem) _then) = _$ClinicalSystemCopyWithImpl;
@useResult
$Res call({
 String id, String name, String summary, String iconKey, int examinationCount, DateTime? lastUpdatedAt
});




}
/// @nodoc
class _$ClinicalSystemCopyWithImpl<$Res>
    implements $ClinicalSystemCopyWith<$Res> {
  _$ClinicalSystemCopyWithImpl(this._self, this._then);

  final ClinicalSystem _self;
  final $Res Function(ClinicalSystem) _then;

/// Create a copy of ClinicalSystem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? summary = null,Object? iconKey = null,Object? examinationCount = null,Object? lastUpdatedAt = freezed,}) {
  return _then(ClinicalSystem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,examinationCount: null == examinationCount ? _self.examinationCount : examinationCount // ignore: cast_nullable_to_non_nullable
as int,lastUpdatedAt: freezed == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClinicalSystem].
extension ClinicalSystemPatterns on ClinicalSystem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClinicalSystem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClinicalSystem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClinicalSystem value)  $default,){
final _that = this;
switch (_that) {
case _ClinicalSystem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClinicalSystem value)?  $default,){
final _that = this;
switch (_that) {
case _ClinicalSystem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String summary,  String iconKey,  int examinationCount,  DateTime? lastUpdatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClinicalSystem() when $default != null:
return $default(_that.id,_that.name,_that.summary,_that.iconKey,_that.examinationCount,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String summary,  String iconKey,  int examinationCount,  DateTime? lastUpdatedAt)  $default,) {final _that = this;
switch (_that) {
case _ClinicalSystem():
return $default(_that.id,_that.name,_that.summary,_that.iconKey,_that.examinationCount,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String summary,  String iconKey,  int examinationCount,  DateTime? lastUpdatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ClinicalSystem() when $default != null:
return $default(_that.id,_that.name,_that.summary,_that.iconKey,_that.examinationCount,_that.lastUpdatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ClinicalSystem implements ClinicalSystem {
  const _ClinicalSystem({required this.id, required this.name, required this.summary, required this.iconKey, required this.examinationCount, this.lastUpdatedAt});
  

@override final  String id;
@override final  String name;
@override final  String summary;
@override final  String iconKey;
@override final  int examinationCount;
@override final  DateTime? lastUpdatedAt;

/// Create a copy of ClinicalSystem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClinicalSystemCopyWith<_ClinicalSystem> get copyWith => __$ClinicalSystemCopyWithImpl<_ClinicalSystem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClinicalSystem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.examinationCount, examinationCount) || other.examinationCount == examinationCount)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,summary,iconKey,examinationCount,lastUpdatedAt);

@override
String toString() {
  return 'ClinicalSystem(id: $id, name: $name, summary: $summary, iconKey: $iconKey, examinationCount: $examinationCount, lastUpdatedAt: $lastUpdatedAt)';
}


}

/// @nodoc
abstract mixin class _$ClinicalSystemCopyWith<$Res> implements $ClinicalSystemCopyWith<$Res> {
  factory _$ClinicalSystemCopyWith(_ClinicalSystem value, $Res Function(_ClinicalSystem) _then) = __$ClinicalSystemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String summary, String iconKey, int examinationCount, DateTime? lastUpdatedAt
});




}
/// @nodoc
class __$ClinicalSystemCopyWithImpl<$Res>
    implements _$ClinicalSystemCopyWith<$Res> {
  __$ClinicalSystemCopyWithImpl(this._self, this._then);

  final _ClinicalSystem _self;
  final $Res Function(_ClinicalSystem) _then;

/// Create a copy of ClinicalSystem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? summary = null,Object? iconKey = null,Object? examinationCount = null,Object? lastUpdatedAt = freezed,}) {
  return _then(_ClinicalSystem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,examinationCount: null == examinationCount ? _self.examinationCount : examinationCount // ignore: cast_nullable_to_non_nullable
as int,lastUpdatedAt: freezed == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
