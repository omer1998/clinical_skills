// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'examination_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExaminationSummary {

 String get id; String get systemId; String get systemName; String get title; String get description; Difficulty get difficulty; int get estimatedMinutes; bool get isFocused; ReviewStatus get reviewStatus; int get stepCount;
/// Create a copy of ExaminationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationSummaryCopyWith<ExaminationSummary> get copyWith => _$ExaminationSummaryCopyWithImpl<ExaminationSummary>(this as ExaminationSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.estimatedMinutes, estimatedMinutes) || other.estimatedMinutes == estimatedMinutes)&&(identical(other.isFocused, isFocused) || other.isFocused == isFocused)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.stepCount, stepCount) || other.stepCount == stepCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,title,description,difficulty,estimatedMinutes,isFocused,reviewStatus,stepCount);

@override
String toString() {
  return 'ExaminationSummary(id: $id, systemId: $systemId, systemName: $systemName, title: $title, description: $description, difficulty: $difficulty, estimatedMinutes: $estimatedMinutes, isFocused: $isFocused, reviewStatus: $reviewStatus, stepCount: $stepCount)';
}


}

/// @nodoc
abstract mixin class $ExaminationSummaryCopyWith<$Res>  {
  factory $ExaminationSummaryCopyWith(ExaminationSummary value, $Res Function(ExaminationSummary) _then) = _$ExaminationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String systemId, String systemName, String title, String description, Difficulty difficulty, int estimatedMinutes, bool isFocused, ReviewStatus reviewStatus, int stepCount
});




}
/// @nodoc
class _$ExaminationSummaryCopyWithImpl<$Res>
    implements $ExaminationSummaryCopyWith<$Res> {
  _$ExaminationSummaryCopyWithImpl(this._self, this._then);

  final ExaminationSummary _self;
  final $Res Function(ExaminationSummary) _then;

/// Create a copy of ExaminationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? title = null,Object? description = null,Object? difficulty = null,Object? estimatedMinutes = null,Object? isFocused = null,Object? reviewStatus = null,Object? stepCount = null,}) {
  return _then(ExaminationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,estimatedMinutes: null == estimatedMinutes ? _self.estimatedMinutes : estimatedMinutes // ignore: cast_nullable_to_non_nullable
as int,isFocused: null == isFocused ? _self.isFocused : isFocused // ignore: cast_nullable_to_non_nullable
as bool,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,stepCount: null == stepCount ? _self.stepCount : stepCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationSummary].
extension ExaminationSummaryPatterns on ExaminationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationSummary value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String title,  String description,  Difficulty difficulty,  int estimatedMinutes,  bool isFocused,  ReviewStatus reviewStatus,  int stepCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationSummary() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.title,_that.description,_that.difficulty,_that.estimatedMinutes,_that.isFocused,_that.reviewStatus,_that.stepCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String title,  String description,  Difficulty difficulty,  int estimatedMinutes,  bool isFocused,  ReviewStatus reviewStatus,  int stepCount)  $default,) {final _that = this;
switch (_that) {
case _ExaminationSummary():
return $default(_that.id,_that.systemId,_that.systemName,_that.title,_that.description,_that.difficulty,_that.estimatedMinutes,_that.isFocused,_that.reviewStatus,_that.stepCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String systemId,  String systemName,  String title,  String description,  Difficulty difficulty,  int estimatedMinutes,  bool isFocused,  ReviewStatus reviewStatus,  int stepCount)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationSummary() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.title,_that.description,_that.difficulty,_that.estimatedMinutes,_that.isFocused,_that.reviewStatus,_that.stepCount);case _:
  return null;

}
}

}

/// @nodoc


class _ExaminationSummary extends ExaminationSummary {
  const _ExaminationSummary({required this.id, required this.systemId, required this.systemName, required this.title, required this.description, required this.difficulty, required this.estimatedMinutes, required this.isFocused, required this.reviewStatus, required this.stepCount}): super._();
  

@override final  String id;
@override final  String systemId;
@override final  String systemName;
@override final  String title;
@override final  String description;
@override final  Difficulty difficulty;
@override final  int estimatedMinutes;
@override final  bool isFocused;
@override final  ReviewStatus reviewStatus;
@override final  int stepCount;

/// Create a copy of ExaminationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationSummaryCopyWith<_ExaminationSummary> get copyWith => __$ExaminationSummaryCopyWithImpl<_ExaminationSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.estimatedMinutes, estimatedMinutes) || other.estimatedMinutes == estimatedMinutes)&&(identical(other.isFocused, isFocused) || other.isFocused == isFocused)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.stepCount, stepCount) || other.stepCount == stepCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,title,description,difficulty,estimatedMinutes,isFocused,reviewStatus,stepCount);

@override
String toString() {
  return 'ExaminationSummary(id: $id, systemId: $systemId, systemName: $systemName, title: $title, description: $description, difficulty: $difficulty, estimatedMinutes: $estimatedMinutes, isFocused: $isFocused, reviewStatus: $reviewStatus, stepCount: $stepCount)';
}


}

/// @nodoc
abstract mixin class _$ExaminationSummaryCopyWith<$Res> implements $ExaminationSummaryCopyWith<$Res> {
  factory _$ExaminationSummaryCopyWith(_ExaminationSummary value, $Res Function(_ExaminationSummary) _then) = __$ExaminationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String systemId, String systemName, String title, String description, Difficulty difficulty, int estimatedMinutes, bool isFocused, ReviewStatus reviewStatus, int stepCount
});




}
/// @nodoc
class __$ExaminationSummaryCopyWithImpl<$Res>
    implements _$ExaminationSummaryCopyWith<$Res> {
  __$ExaminationSummaryCopyWithImpl(this._self, this._then);

  final _ExaminationSummary _self;
  final $Res Function(_ExaminationSummary) _then;

/// Create a copy of ExaminationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? title = null,Object? description = null,Object? difficulty = null,Object? estimatedMinutes = null,Object? isFocused = null,Object? reviewStatus = null,Object? stepCount = null,}) {
  return _then(_ExaminationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,estimatedMinutes: null == estimatedMinutes ? _self.estimatedMinutes : estimatedMinutes // ignore: cast_nullable_to_non_nullable
as int,isFocused: null == isFocused ? _self.isFocused : isFocused // ignore: cast_nullable_to_non_nullable
as bool,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,stepCount: null == stepCount ? _self.stepCount : stepCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
