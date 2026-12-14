// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_catalogue.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SystemCatalogue {

 ClinicalSystem get system; List<ExaminationSummary> get comprehensiveExaminations; List<ExaminationSummary> get focusedExaminations;
/// Create a copy of SystemCatalogue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SystemCatalogueCopyWith<SystemCatalogue> get copyWith => _$SystemCatalogueCopyWithImpl<SystemCatalogue>(this as SystemCatalogue, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemCatalogue&&(identical(other.system, system) || other.system == system)&&const DeepCollectionEquality().equals(other.comprehensiveExaminations, comprehensiveExaminations)&&const DeepCollectionEquality().equals(other.focusedExaminations, focusedExaminations));
}


@override
int get hashCode => Object.hash(runtimeType,system,const DeepCollectionEquality().hash(comprehensiveExaminations),const DeepCollectionEquality().hash(focusedExaminations));

@override
String toString() {
  return 'SystemCatalogue(system: $system, comprehensiveExaminations: $comprehensiveExaminations, focusedExaminations: $focusedExaminations)';
}


}

/// @nodoc
abstract mixin class $SystemCatalogueCopyWith<$Res>  {
  factory $SystemCatalogueCopyWith(SystemCatalogue value, $Res Function(SystemCatalogue) _then) = _$SystemCatalogueCopyWithImpl;
@useResult
$Res call({
 ClinicalSystem system, List<ExaminationSummary> comprehensiveExaminations, List<ExaminationSummary> focusedExaminations
});


$ClinicalSystemCopyWith<$Res> get system;

}
/// @nodoc
class _$SystemCatalogueCopyWithImpl<$Res>
    implements $SystemCatalogueCopyWith<$Res> {
  _$SystemCatalogueCopyWithImpl(this._self, this._then);

  final SystemCatalogue _self;
  final $Res Function(SystemCatalogue) _then;

/// Create a copy of SystemCatalogue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? system = null,Object? comprehensiveExaminations = null,Object? focusedExaminations = null,}) {
  return _then(SystemCatalogue(
system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as ClinicalSystem,comprehensiveExaminations: null == comprehensiveExaminations ? _self.comprehensiveExaminations : comprehensiveExaminations // ignore: cast_nullable_to_non_nullable
as List<ExaminationSummary>,focusedExaminations: null == focusedExaminations ? _self.focusedExaminations : focusedExaminations // ignore: cast_nullable_to_non_nullable
as List<ExaminationSummary>,
  ));
}
/// Create a copy of SystemCatalogue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClinicalSystemCopyWith<$Res> get system {
  
  return $ClinicalSystemCopyWith<$Res>(_self.system, (value) {
    return _then(_self.copyWith(system: value));
  });
}
}


/// Adds pattern-matching-related methods to [SystemCatalogue].
extension SystemCataloguePatterns on SystemCatalogue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SystemCatalogue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SystemCatalogue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SystemCatalogue value)  $default,){
final _that = this;
switch (_that) {
case _SystemCatalogue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SystemCatalogue value)?  $default,){
final _that = this;
switch (_that) {
case _SystemCatalogue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ClinicalSystem system,  List<ExaminationSummary> comprehensiveExaminations,  List<ExaminationSummary> focusedExaminations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SystemCatalogue() when $default != null:
return $default(_that.system,_that.comprehensiveExaminations,_that.focusedExaminations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ClinicalSystem system,  List<ExaminationSummary> comprehensiveExaminations,  List<ExaminationSummary> focusedExaminations)  $default,) {final _that = this;
switch (_that) {
case _SystemCatalogue():
return $default(_that.system,_that.comprehensiveExaminations,_that.focusedExaminations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ClinicalSystem system,  List<ExaminationSummary> comprehensiveExaminations,  List<ExaminationSummary> focusedExaminations)?  $default,) {final _that = this;
switch (_that) {
case _SystemCatalogue() when $default != null:
return $default(_that.system,_that.comprehensiveExaminations,_that.focusedExaminations);case _:
  return null;

}
}

}

/// @nodoc


class _SystemCatalogue implements SystemCatalogue {
  const _SystemCatalogue({required this.system, required  List<ExaminationSummary> comprehensiveExaminations, required  List<ExaminationSummary> focusedExaminations}): _comprehensiveExaminations = comprehensiveExaminations,_focusedExaminations = focusedExaminations;
  

@override final  ClinicalSystem system;
 final  List<ExaminationSummary> _comprehensiveExaminations;
@override List<ExaminationSummary> get comprehensiveExaminations {
  if (_comprehensiveExaminations is EqualUnmodifiableListView) return _comprehensiveExaminations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comprehensiveExaminations);
}

 final  List<ExaminationSummary> _focusedExaminations;
@override List<ExaminationSummary> get focusedExaminations {
  if (_focusedExaminations is EqualUnmodifiableListView) return _focusedExaminations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_focusedExaminations);
}


/// Create a copy of SystemCatalogue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SystemCatalogueCopyWith<_SystemCatalogue> get copyWith => __$SystemCatalogueCopyWithImpl<_SystemCatalogue>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SystemCatalogue&&(identical(other.system, system) || other.system == system)&&const DeepCollectionEquality().equals(other._comprehensiveExaminations, _comprehensiveExaminations)&&const DeepCollectionEquality().equals(other._focusedExaminations, _focusedExaminations));
}


@override
int get hashCode => Object.hash(runtimeType,system,const DeepCollectionEquality().hash(_comprehensiveExaminations),const DeepCollectionEquality().hash(_focusedExaminations));

@override
String toString() {
  return 'SystemCatalogue(system: $system, comprehensiveExaminations: $comprehensiveExaminations, focusedExaminations: $focusedExaminations)';
}


}

/// @nodoc
abstract mixin class _$SystemCatalogueCopyWith<$Res> implements $SystemCatalogueCopyWith<$Res> {
  factory _$SystemCatalogueCopyWith(_SystemCatalogue value, $Res Function(_SystemCatalogue) _then) = __$SystemCatalogueCopyWithImpl;
@override @useResult
$Res call({
 ClinicalSystem system, List<ExaminationSummary> comprehensiveExaminations, List<ExaminationSummary> focusedExaminations
});


@override $ClinicalSystemCopyWith<$Res> get system;

}
/// @nodoc
class __$SystemCatalogueCopyWithImpl<$Res>
    implements _$SystemCatalogueCopyWith<$Res> {
  __$SystemCatalogueCopyWithImpl(this._self, this._then);

  final _SystemCatalogue _self;
  final $Res Function(_SystemCatalogue) _then;

/// Create a copy of SystemCatalogue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? system = null,Object? comprehensiveExaminations = null,Object? focusedExaminations = null,}) {
  return _then(_SystemCatalogue(
system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as ClinicalSystem,comprehensiveExaminations: null == comprehensiveExaminations ? _self._comprehensiveExaminations : comprehensiveExaminations // ignore: cast_nullable_to_non_nullable
as List<ExaminationSummary>,focusedExaminations: null == focusedExaminations ? _self._focusedExaminations : focusedExaminations // ignore: cast_nullable_to_non_nullable
as List<ExaminationSummary>,
  ));
}

/// Create a copy of SystemCatalogue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClinicalSystemCopyWith<$Res> get system {
  
  return $ClinicalSystemCopyWith<$Res>(_self.system, (value) {
    return _then(_self.copyWith(system: value));
  });
}
}

// dart format on
