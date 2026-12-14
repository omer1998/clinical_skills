// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step_abnormality.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StepAbnormality {

 String get title; String? get features; String? get significance; String? get linkedSignId;
/// Create a copy of StepAbnormality
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepAbnormalityCopyWith<StepAbnormality> get copyWith => _$StepAbnormalityCopyWithImpl<StepAbnormality>(this as StepAbnormality, _$identity);

  /// Serializes this StepAbnormality to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepAbnormality&&(identical(other.title, title) || other.title == title)&&(identical(other.features, features) || other.features == features)&&(identical(other.significance, significance) || other.significance == significance)&&(identical(other.linkedSignId, linkedSignId) || other.linkedSignId == linkedSignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,features,significance,linkedSignId);

@override
String toString() {
  return 'StepAbnormality(title: $title, features: $features, significance: $significance, linkedSignId: $linkedSignId)';
}


}

/// @nodoc
abstract mixin class $StepAbnormalityCopyWith<$Res>  {
  factory $StepAbnormalityCopyWith(StepAbnormality value, $Res Function(StepAbnormality) _then) = _$StepAbnormalityCopyWithImpl;
@useResult
$Res call({
 String title, String? features, String? significance, String? linkedSignId
});




}
/// @nodoc
class _$StepAbnormalityCopyWithImpl<$Res>
    implements $StepAbnormalityCopyWith<$Res> {
  _$StepAbnormalityCopyWithImpl(this._self, this._then);

  final StepAbnormality _self;
  final $Res Function(StepAbnormality) _then;

/// Create a copy of StepAbnormality
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? features = freezed,Object? significance = freezed,Object? linkedSignId = freezed,}) {
  return _then(StepAbnormality(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,features: freezed == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as String?,significance: freezed == significance ? _self.significance : significance // ignore: cast_nullable_to_non_nullable
as String?,linkedSignId: freezed == linkedSignId ? _self.linkedSignId : linkedSignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StepAbnormality].
extension StepAbnormalityPatterns on StepAbnormality {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StepAbnormality value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StepAbnormality() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StepAbnormality value)  $default,){
final _that = this;
switch (_that) {
case _StepAbnormality():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StepAbnormality value)?  $default,){
final _that = this;
switch (_that) {
case _StepAbnormality() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? features,  String? significance,  String? linkedSignId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StepAbnormality() when $default != null:
return $default(_that.title,_that.features,_that.significance,_that.linkedSignId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? features,  String? significance,  String? linkedSignId)  $default,) {final _that = this;
switch (_that) {
case _StepAbnormality():
return $default(_that.title,_that.features,_that.significance,_that.linkedSignId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? features,  String? significance,  String? linkedSignId)?  $default,) {final _that = this;
switch (_that) {
case _StepAbnormality() when $default != null:
return $default(_that.title,_that.features,_that.significance,_that.linkedSignId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StepAbnormality extends StepAbnormality {
  const _StepAbnormality({required this.title, this.features, this.significance, this.linkedSignId}): super._();
  factory _StepAbnormality.fromJson(Map<String, dynamic> json) => _$StepAbnormalityFromJson(json);

@override final  String title;
@override final  String? features;
@override final  String? significance;
@override final  String? linkedSignId;

/// Create a copy of StepAbnormality
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StepAbnormalityCopyWith<_StepAbnormality> get copyWith => __$StepAbnormalityCopyWithImpl<_StepAbnormality>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StepAbnormalityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StepAbnormality&&(identical(other.title, title) || other.title == title)&&(identical(other.features, features) || other.features == features)&&(identical(other.significance, significance) || other.significance == significance)&&(identical(other.linkedSignId, linkedSignId) || other.linkedSignId == linkedSignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,features,significance,linkedSignId);

@override
String toString() {
  return 'StepAbnormality(title: $title, features: $features, significance: $significance, linkedSignId: $linkedSignId)';
}


}

/// @nodoc
abstract mixin class _$StepAbnormalityCopyWith<$Res> implements $StepAbnormalityCopyWith<$Res> {
  factory _$StepAbnormalityCopyWith(_StepAbnormality value, $Res Function(_StepAbnormality) _then) = __$StepAbnormalityCopyWithImpl;
@override @useResult
$Res call({
 String title, String? features, String? significance, String? linkedSignId
});




}
/// @nodoc
class __$StepAbnormalityCopyWithImpl<$Res>
    implements _$StepAbnormalityCopyWith<$Res> {
  __$StepAbnormalityCopyWithImpl(this._self, this._then);

  final _StepAbnormality _self;
  final $Res Function(_StepAbnormality) _then;

/// Create a copy of StepAbnormality
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? features = freezed,Object? significance = freezed,Object? linkedSignId = freezed,}) {
  return _then(_StepAbnormality(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,features: freezed == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as String?,significance: freezed == significance ? _self.significance : significance // ignore: cast_nullable_to_non_nullable
as String?,linkedSignId: freezed == linkedSignId ? _self.linkedSignId : linkedSignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
