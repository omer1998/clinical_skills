// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'framework_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FrameworkViewData {

 ExaminationFramework get framework; Set<String> get completedStepIds;
/// Create a copy of FrameworkViewData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrameworkViewDataCopyWith<FrameworkViewData> get copyWith => _$FrameworkViewDataCopyWithImpl<FrameworkViewData>(this as FrameworkViewData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrameworkViewData&&(identical(other.framework, framework) || other.framework == framework)&&const DeepCollectionEquality().equals(other.completedStepIds, completedStepIds));
}


@override
int get hashCode => Object.hash(runtimeType,framework,const DeepCollectionEquality().hash(completedStepIds));

@override
String toString() {
  return 'FrameworkViewData(framework: $framework, completedStepIds: $completedStepIds)';
}


}

/// @nodoc
abstract mixin class $FrameworkViewDataCopyWith<$Res>  {
  factory $FrameworkViewDataCopyWith(FrameworkViewData value, $Res Function(FrameworkViewData) _then) = _$FrameworkViewDataCopyWithImpl;
@useResult
$Res call({
 ExaminationFramework framework, Set<String> completedStepIds
});


$ExaminationFrameworkCopyWith<$Res> get framework;

}
/// @nodoc
class _$FrameworkViewDataCopyWithImpl<$Res>
    implements $FrameworkViewDataCopyWith<$Res> {
  _$FrameworkViewDataCopyWithImpl(this._self, this._then);

  final FrameworkViewData _self;
  final $Res Function(FrameworkViewData) _then;

/// Create a copy of FrameworkViewData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? framework = null,Object? completedStepIds = null,}) {
  return _then(FrameworkViewData(
framework: null == framework ? _self.framework : framework // ignore: cast_nullable_to_non_nullable
as ExaminationFramework,completedStepIds: null == completedStepIds ? _self.completedStepIds : completedStepIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}
/// Create a copy of FrameworkViewData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationFrameworkCopyWith<$Res> get framework {
  
  return $ExaminationFrameworkCopyWith<$Res>(_self.framework, (value) {
    return _then(_self.copyWith(framework: value));
  });
}
}


/// Adds pattern-matching-related methods to [FrameworkViewData].
extension FrameworkViewDataPatterns on FrameworkViewData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FrameworkViewData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FrameworkViewData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrameworkViewData value)  $default,){
final _that = this;
switch (_that) {
case _FrameworkViewData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrameworkViewData value)?  $default,){
final _that = this;
switch (_that) {
case _FrameworkViewData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExaminationFramework framework,  Set<String> completedStepIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FrameworkViewData() when $default != null:
return $default(_that.framework,_that.completedStepIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExaminationFramework framework,  Set<String> completedStepIds)  $default,) {final _that = this;
switch (_that) {
case _FrameworkViewData():
return $default(_that.framework,_that.completedStepIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExaminationFramework framework,  Set<String> completedStepIds)?  $default,) {final _that = this;
switch (_that) {
case _FrameworkViewData() when $default != null:
return $default(_that.framework,_that.completedStepIds);case _:
  return null;

}
}

}

/// @nodoc


class _FrameworkViewData implements FrameworkViewData {
  const _FrameworkViewData({required this.framework, required  Set<String> completedStepIds}): _completedStepIds = completedStepIds;
  

@override final  ExaminationFramework framework;
 final  Set<String> _completedStepIds;
@override Set<String> get completedStepIds {
  if (_completedStepIds is EqualUnmodifiableSetView) return _completedStepIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_completedStepIds);
}


/// Create a copy of FrameworkViewData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrameworkViewDataCopyWith<_FrameworkViewData> get copyWith => __$FrameworkViewDataCopyWithImpl<_FrameworkViewData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrameworkViewData&&(identical(other.framework, framework) || other.framework == framework)&&const DeepCollectionEquality().equals(other._completedStepIds, _completedStepIds));
}


@override
int get hashCode => Object.hash(runtimeType,framework,const DeepCollectionEquality().hash(_completedStepIds));

@override
String toString() {
  return 'FrameworkViewData(framework: $framework, completedStepIds: $completedStepIds)';
}


}

/// @nodoc
abstract mixin class _$FrameworkViewDataCopyWith<$Res> implements $FrameworkViewDataCopyWith<$Res> {
  factory _$FrameworkViewDataCopyWith(_FrameworkViewData value, $Res Function(_FrameworkViewData) _then) = __$FrameworkViewDataCopyWithImpl;
@override @useResult
$Res call({
 ExaminationFramework framework, Set<String> completedStepIds
});


@override $ExaminationFrameworkCopyWith<$Res> get framework;

}
/// @nodoc
class __$FrameworkViewDataCopyWithImpl<$Res>
    implements _$FrameworkViewDataCopyWith<$Res> {
  __$FrameworkViewDataCopyWithImpl(this._self, this._then);

  final _FrameworkViewData _self;
  final $Res Function(_FrameworkViewData) _then;

/// Create a copy of FrameworkViewData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? framework = null,Object? completedStepIds = null,}) {
  return _then(_FrameworkViewData(
framework: null == framework ? _self.framework : framework // ignore: cast_nullable_to_non_nullable
as ExaminationFramework,completedStepIds: null == completedStepIds ? _self._completedStepIds : completedStepIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

/// Create a copy of FrameworkViewData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationFrameworkCopyWith<$Res> get framework {
  
  return $ExaminationFrameworkCopyWith<$Res>(_self.framework, (value) {
    return _then(_self.copyWith(framework: value));
  });
}
}

// dart format on
