// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeDashboard {

 OverallProgress get progress; List<ClinicalSystem> get systems; ExaminationSummary? get featuredExamination;
/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeDashboardCopyWith<HomeDashboard> get copyWith => _$HomeDashboardCopyWithImpl<HomeDashboard>(this as HomeDashboard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeDashboard&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other.systems, systems)&&(identical(other.featuredExamination, featuredExamination) || other.featuredExamination == featuredExamination));
}


@override
int get hashCode => Object.hash(runtimeType,progress,const DeepCollectionEquality().hash(systems),featuredExamination);

@override
String toString() {
  return 'HomeDashboard(progress: $progress, systems: $systems, featuredExamination: $featuredExamination)';
}


}

/// @nodoc
abstract mixin class $HomeDashboardCopyWith<$Res>  {
  factory $HomeDashboardCopyWith(HomeDashboard value, $Res Function(HomeDashboard) _then) = _$HomeDashboardCopyWithImpl;
@useResult
$Res call({
 OverallProgress progress, List<ClinicalSystem> systems, ExaminationSummary? featuredExamination
});


$OverallProgressCopyWith<$Res> get progress;$ExaminationSummaryCopyWith<$Res>? get featuredExamination;

}
/// @nodoc
class _$HomeDashboardCopyWithImpl<$Res>
    implements $HomeDashboardCopyWith<$Res> {
  _$HomeDashboardCopyWithImpl(this._self, this._then);

  final HomeDashboard _self;
  final $Res Function(HomeDashboard) _then;

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progress = null,Object? systems = null,Object? featuredExamination = freezed,}) {
  return _then(HomeDashboard(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as OverallProgress,systems: null == systems ? _self.systems : systems // ignore: cast_nullable_to_non_nullable
as List<ClinicalSystem>,featuredExamination: freezed == featuredExamination ? _self.featuredExamination : featuredExamination // ignore: cast_nullable_to_non_nullable
as ExaminationSummary?,
  ));
}
/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverallProgressCopyWith<$Res> get progress {
  
  return $OverallProgressCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationSummaryCopyWith<$Res>? get featuredExamination {
    if (_self.featuredExamination == null) {
    return null;
  }

  return $ExaminationSummaryCopyWith<$Res>(_self.featuredExamination!, (value) {
    return _then(_self.copyWith(featuredExamination: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeDashboard].
extension HomeDashboardPatterns on HomeDashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeDashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeDashboard value)  $default,){
final _that = this;
switch (_that) {
case _HomeDashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeDashboard value)?  $default,){
final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OverallProgress progress,  List<ClinicalSystem> systems,  ExaminationSummary? featuredExamination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
return $default(_that.progress,_that.systems,_that.featuredExamination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OverallProgress progress,  List<ClinicalSystem> systems,  ExaminationSummary? featuredExamination)  $default,) {final _that = this;
switch (_that) {
case _HomeDashboard():
return $default(_that.progress,_that.systems,_that.featuredExamination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OverallProgress progress,  List<ClinicalSystem> systems,  ExaminationSummary? featuredExamination)?  $default,) {final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
return $default(_that.progress,_that.systems,_that.featuredExamination);case _:
  return null;

}
}

}

/// @nodoc


class _HomeDashboard implements HomeDashboard {
  const _HomeDashboard({required this.progress, required  List<ClinicalSystem> systems, this.featuredExamination}): _systems = systems;
  

@override final  OverallProgress progress;
 final  List<ClinicalSystem> _systems;
@override List<ClinicalSystem> get systems {
  if (_systems is EqualUnmodifiableListView) return _systems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_systems);
}

@override final  ExaminationSummary? featuredExamination;

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeDashboardCopyWith<_HomeDashboard> get copyWith => __$HomeDashboardCopyWithImpl<_HomeDashboard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeDashboard&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other._systems, _systems)&&(identical(other.featuredExamination, featuredExamination) || other.featuredExamination == featuredExamination));
}


@override
int get hashCode => Object.hash(runtimeType,progress,const DeepCollectionEquality().hash(_systems),featuredExamination);

@override
String toString() {
  return 'HomeDashboard(progress: $progress, systems: $systems, featuredExamination: $featuredExamination)';
}


}

/// @nodoc
abstract mixin class _$HomeDashboardCopyWith<$Res> implements $HomeDashboardCopyWith<$Res> {
  factory _$HomeDashboardCopyWith(_HomeDashboard value, $Res Function(_HomeDashboard) _then) = __$HomeDashboardCopyWithImpl;
@override @useResult
$Res call({
 OverallProgress progress, List<ClinicalSystem> systems, ExaminationSummary? featuredExamination
});


@override $OverallProgressCopyWith<$Res> get progress;@override $ExaminationSummaryCopyWith<$Res>? get featuredExamination;

}
/// @nodoc
class __$HomeDashboardCopyWithImpl<$Res>
    implements _$HomeDashboardCopyWith<$Res> {
  __$HomeDashboardCopyWithImpl(this._self, this._then);

  final _HomeDashboard _self;
  final $Res Function(_HomeDashboard) _then;

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progress = null,Object? systems = null,Object? featuredExamination = freezed,}) {
  return _then(_HomeDashboard(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as OverallProgress,systems: null == systems ? _self._systems : systems // ignore: cast_nullable_to_non_nullable
as List<ClinicalSystem>,featuredExamination: freezed == featuredExamination ? _self.featuredExamination : featuredExamination // ignore: cast_nullable_to_non_nullable
as ExaminationSummary?,
  ));
}

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverallProgressCopyWith<$Res> get progress {
  
  return $OverallProgressCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExaminationSummaryCopyWith<$Res>? get featuredExamination {
    if (_self.featuredExamination == null) {
    return null;
  }

  return $ExaminationSummaryCopyWith<$Res>(_self.featuredExamination!, (value) {
    return _then(_self.copyWith(featuredExamination: value));
  });
}
}

// dart format on
