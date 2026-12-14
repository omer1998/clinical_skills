// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'examination_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExaminationQuery {

 String get text; ExaminationScope get scope;
/// Create a copy of ExaminationQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationQueryCopyWith<ExaminationQuery> get copyWith => _$ExaminationQueryCopyWithImpl<ExaminationQuery>(this as ExaminationQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationQuery&&(identical(other.text, text) || other.text == text)&&(identical(other.scope, scope) || other.scope == scope));
}


@override
int get hashCode => Object.hash(runtimeType,text,scope);

@override
String toString() {
  return 'ExaminationQuery(text: $text, scope: $scope)';
}


}

/// @nodoc
abstract mixin class $ExaminationQueryCopyWith<$Res>  {
  factory $ExaminationQueryCopyWith(ExaminationQuery value, $Res Function(ExaminationQuery) _then) = _$ExaminationQueryCopyWithImpl;
@useResult
$Res call({
 String text, ExaminationScope scope
});




}
/// @nodoc
class _$ExaminationQueryCopyWithImpl<$Res>
    implements $ExaminationQueryCopyWith<$Res> {
  _$ExaminationQueryCopyWithImpl(this._self, this._then);

  final ExaminationQuery _self;
  final $Res Function(ExaminationQuery) _then;

/// Create a copy of ExaminationQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? scope = null,}) {
  return _then(ExaminationQuery(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as ExaminationScope,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationQuery].
extension ExaminationQueryPatterns on ExaminationQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationQuery value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  ExaminationScope scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationQuery() when $default != null:
return $default(_that.text,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  ExaminationScope scope)  $default,) {final _that = this;
switch (_that) {
case _ExaminationQuery():
return $default(_that.text,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  ExaminationScope scope)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationQuery() when $default != null:
return $default(_that.text,_that.scope);case _:
  return null;

}
}

}

/// @nodoc


class _ExaminationQuery extends ExaminationQuery {
  const _ExaminationQuery({this.text = '', this.scope = ExaminationScope.all}): super._();
  

@override@JsonKey() final  String text;
@override@JsonKey() final  ExaminationScope scope;

/// Create a copy of ExaminationQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationQueryCopyWith<_ExaminationQuery> get copyWith => __$ExaminationQueryCopyWithImpl<_ExaminationQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationQuery&&(identical(other.text, text) || other.text == text)&&(identical(other.scope, scope) || other.scope == scope));
}


@override
int get hashCode => Object.hash(runtimeType,text,scope);

@override
String toString() {
  return 'ExaminationQuery(text: $text, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$ExaminationQueryCopyWith<$Res> implements $ExaminationQueryCopyWith<$Res> {
  factory _$ExaminationQueryCopyWith(_ExaminationQuery value, $Res Function(_ExaminationQuery) _then) = __$ExaminationQueryCopyWithImpl;
@override @useResult
$Res call({
 String text, ExaminationScope scope
});




}
/// @nodoc
class __$ExaminationQueryCopyWithImpl<$Res>
    implements _$ExaminationQueryCopyWith<$Res> {
  __$ExaminationQueryCopyWithImpl(this._self, this._then);

  final _ExaminationQuery _self;
  final $Res Function(_ExaminationQuery) _then;

/// Create a copy of ExaminationQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? scope = null,}) {
  return _then(_ExaminationQuery(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as ExaminationScope,
  ));
}


}

// dart format on
