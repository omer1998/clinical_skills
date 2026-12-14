// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StepDetailData {

 ExaminationStep get step; bool get isCompleted;
/// Create a copy of StepDetailData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepDetailDataCopyWith<StepDetailData> get copyWith => _$StepDetailDataCopyWithImpl<StepDetailData>(this as StepDetailData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepDetailData&&(identical(other.step, step) || other.step == step)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,step,isCompleted);

@override
String toString() {
  return 'StepDetailData(step: $step, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class $StepDetailDataCopyWith<$Res>  {
  factory $StepDetailDataCopyWith(StepDetailData value, $Res Function(StepDetailData) _then) = _$StepDetailDataCopyWithImpl;
@useResult
$Res call({
 ExaminationStep step, bool isCompleted
});


$ExaminationStepCopyWith<$Res> get step;

}
/// @nodoc
class _$StepDetailDataCopyWithImpl<$Res>
    implements $StepDetailDataCopyWith<$Res> {
  _$StepDetailDataCopyWithImpl(this._self, this._then);

  final StepDetailData _self;
  final $Res Function(StepDetailData) _then;

/// Create a copy of StepDetailData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? isCompleted = null,}) {
  return _then(StepDetailData(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ExaminationStep,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of StepDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationStepCopyWith<$Res> get step {
  
  return $ExaminationStepCopyWith<$Res>(_self.step, (value) {
    return _then(_self.copyWith(step: value));
  });
}
}


/// Adds pattern-matching-related methods to [StepDetailData].
extension StepDetailDataPatterns on StepDetailData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StepDetailData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StepDetailData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StepDetailData value)  $default,){
final _that = this;
switch (_that) {
case _StepDetailData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StepDetailData value)?  $default,){
final _that = this;
switch (_that) {
case _StepDetailData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExaminationStep step,  bool isCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StepDetailData() when $default != null:
return $default(_that.step,_that.isCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExaminationStep step,  bool isCompleted)  $default,) {final _that = this;
switch (_that) {
case _StepDetailData():
return $default(_that.step,_that.isCompleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExaminationStep step,  bool isCompleted)?  $default,) {final _that = this;
switch (_that) {
case _StepDetailData() when $default != null:
return $default(_that.step,_that.isCompleted);case _:
  return null;

}
}

}

/// @nodoc


class _StepDetailData implements StepDetailData {
  const _StepDetailData({required this.step, required this.isCompleted});
  

@override final  ExaminationStep step;
@override final  bool isCompleted;

/// Create a copy of StepDetailData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StepDetailDataCopyWith<_StepDetailData> get copyWith => __$StepDetailDataCopyWithImpl<_StepDetailData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StepDetailData&&(identical(other.step, step) || other.step == step)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,step,isCompleted);

@override
String toString() {
  return 'StepDetailData(step: $step, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class _$StepDetailDataCopyWith<$Res> implements $StepDetailDataCopyWith<$Res> {
  factory _$StepDetailDataCopyWith(_StepDetailData value, $Res Function(_StepDetailData) _then) = __$StepDetailDataCopyWithImpl;
@override @useResult
$Res call({
 ExaminationStep step, bool isCompleted
});


@override $ExaminationStepCopyWith<$Res> get step;

}
/// @nodoc
class __$StepDetailDataCopyWithImpl<$Res>
    implements _$StepDetailDataCopyWith<$Res> {
  __$StepDetailDataCopyWithImpl(this._self, this._then);

  final _StepDetailData _self;
  final $Res Function(_StepDetailData) _then;

/// Create a copy of StepDetailData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? isCompleted = null,}) {
  return _then(_StepDetailData(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ExaminationStep,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of StepDetailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationStepCopyWith<$Res> get step {
  
  return $ExaminationStepCopyWith<$Res>(_self.step, (value) {
    return _then(_self.copyWith(step: value));
  });
}
}

// dart format on
