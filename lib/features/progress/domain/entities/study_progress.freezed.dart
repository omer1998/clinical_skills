// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'study_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExaminationProgress {

 String get examinationId; String get examinationTitle; String get systemId; String get systemName; int get completedSteps; int get totalSteps; DateTime get lastOpenedAt;
/// Create a copy of ExaminationProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationProgressCopyWith<ExaminationProgress> get copyWith => _$ExaminationProgressCopyWithImpl<ExaminationProgress>(this as ExaminationProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationProgress&&(identical(other.examinationId, examinationId) || other.examinationId == examinationId)&&(identical(other.examinationTitle, examinationTitle) || other.examinationTitle == examinationTitle)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.completedSteps, completedSteps) || other.completedSteps == completedSteps)&&(identical(other.totalSteps, totalSteps) || other.totalSteps == totalSteps)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt));
}


@override
int get hashCode => Object.hash(runtimeType,examinationId,examinationTitle,systemId,systemName,completedSteps,totalSteps,lastOpenedAt);

@override
String toString() {
  return 'ExaminationProgress(examinationId: $examinationId, examinationTitle: $examinationTitle, systemId: $systemId, systemName: $systemName, completedSteps: $completedSteps, totalSteps: $totalSteps, lastOpenedAt: $lastOpenedAt)';
}


}

/// @nodoc
abstract mixin class $ExaminationProgressCopyWith<$Res>  {
  factory $ExaminationProgressCopyWith(ExaminationProgress value, $Res Function(ExaminationProgress) _then) = _$ExaminationProgressCopyWithImpl;
@useResult
$Res call({
 String examinationId, String examinationTitle, String systemId, String systemName, int completedSteps, int totalSteps, DateTime lastOpenedAt
});




}
/// @nodoc
class _$ExaminationProgressCopyWithImpl<$Res>
    implements $ExaminationProgressCopyWith<$Res> {
  _$ExaminationProgressCopyWithImpl(this._self, this._then);

  final ExaminationProgress _self;
  final $Res Function(ExaminationProgress) _then;

/// Create a copy of ExaminationProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examinationId = null,Object? examinationTitle = null,Object? systemId = null,Object? systemName = null,Object? completedSteps = null,Object? totalSteps = null,Object? lastOpenedAt = null,}) {
  return _then(ExaminationProgress(
examinationId: null == examinationId ? _self.examinationId : examinationId // ignore: cast_nullable_to_non_nullable
as String,examinationTitle: null == examinationTitle ? _self.examinationTitle : examinationTitle // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,completedSteps: null == completedSteps ? _self.completedSteps : completedSteps // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,lastOpenedAt: null == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationProgress].
extension ExaminationProgressPatterns on ExaminationProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationProgress value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationProgress value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String examinationId,  String examinationTitle,  String systemId,  String systemName,  int completedSteps,  int totalSteps,  DateTime lastOpenedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationProgress() when $default != null:
return $default(_that.examinationId,_that.examinationTitle,_that.systemId,_that.systemName,_that.completedSteps,_that.totalSteps,_that.lastOpenedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String examinationId,  String examinationTitle,  String systemId,  String systemName,  int completedSteps,  int totalSteps,  DateTime lastOpenedAt)  $default,) {final _that = this;
switch (_that) {
case _ExaminationProgress():
return $default(_that.examinationId,_that.examinationTitle,_that.systemId,_that.systemName,_that.completedSteps,_that.totalSteps,_that.lastOpenedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String examinationId,  String examinationTitle,  String systemId,  String systemName,  int completedSteps,  int totalSteps,  DateTime lastOpenedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationProgress() when $default != null:
return $default(_that.examinationId,_that.examinationTitle,_that.systemId,_that.systemName,_that.completedSteps,_that.totalSteps,_that.lastOpenedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ExaminationProgress extends ExaminationProgress {
  const _ExaminationProgress({required this.examinationId, required this.examinationTitle, required this.systemId, required this.systemName, required this.completedSteps, required this.totalSteps, required this.lastOpenedAt}): super._();
  

@override final  String examinationId;
@override final  String examinationTitle;
@override final  String systemId;
@override final  String systemName;
@override final  int completedSteps;
@override final  int totalSteps;
@override final  DateTime lastOpenedAt;

/// Create a copy of ExaminationProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationProgressCopyWith<_ExaminationProgress> get copyWith => __$ExaminationProgressCopyWithImpl<_ExaminationProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationProgress&&(identical(other.examinationId, examinationId) || other.examinationId == examinationId)&&(identical(other.examinationTitle, examinationTitle) || other.examinationTitle == examinationTitle)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.completedSteps, completedSteps) || other.completedSteps == completedSteps)&&(identical(other.totalSteps, totalSteps) || other.totalSteps == totalSteps)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt));
}


@override
int get hashCode => Object.hash(runtimeType,examinationId,examinationTitle,systemId,systemName,completedSteps,totalSteps,lastOpenedAt);

@override
String toString() {
  return 'ExaminationProgress(examinationId: $examinationId, examinationTitle: $examinationTitle, systemId: $systemId, systemName: $systemName, completedSteps: $completedSteps, totalSteps: $totalSteps, lastOpenedAt: $lastOpenedAt)';
}


}

/// @nodoc
abstract mixin class _$ExaminationProgressCopyWith<$Res> implements $ExaminationProgressCopyWith<$Res> {
  factory _$ExaminationProgressCopyWith(_ExaminationProgress value, $Res Function(_ExaminationProgress) _then) = __$ExaminationProgressCopyWithImpl;
@override @useResult
$Res call({
 String examinationId, String examinationTitle, String systemId, String systemName, int completedSteps, int totalSteps, DateTime lastOpenedAt
});




}
/// @nodoc
class __$ExaminationProgressCopyWithImpl<$Res>
    implements _$ExaminationProgressCopyWith<$Res> {
  __$ExaminationProgressCopyWithImpl(this._self, this._then);

  final _ExaminationProgress _self;
  final $Res Function(_ExaminationProgress) _then;

/// Create a copy of ExaminationProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examinationId = null,Object? examinationTitle = null,Object? systemId = null,Object? systemName = null,Object? completedSteps = null,Object? totalSteps = null,Object? lastOpenedAt = null,}) {
  return _then(_ExaminationProgress(
examinationId: null == examinationId ? _self.examinationId : examinationId // ignore: cast_nullable_to_non_nullable
as String,examinationTitle: null == examinationTitle ? _self.examinationTitle : examinationTitle // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,completedSteps: null == completedSteps ? _self.completedSteps : completedSteps // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,lastOpenedAt: null == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$OverallProgress {

 int get studiedExaminations; int get completedExaminations; int get totalDetailedExaminations; int get completedSteps; int get totalSteps; List<ExaminationProgress> get recentExaminations; List<ExaminationProgress> get dueForRevision;
/// Create a copy of OverallProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverallProgressCopyWith<OverallProgress> get copyWith => _$OverallProgressCopyWithImpl<OverallProgress>(this as OverallProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverallProgress&&(identical(other.studiedExaminations, studiedExaminations) || other.studiedExaminations == studiedExaminations)&&(identical(other.completedExaminations, completedExaminations) || other.completedExaminations == completedExaminations)&&(identical(other.totalDetailedExaminations, totalDetailedExaminations) || other.totalDetailedExaminations == totalDetailedExaminations)&&(identical(other.completedSteps, completedSteps) || other.completedSteps == completedSteps)&&(identical(other.totalSteps, totalSteps) || other.totalSteps == totalSteps)&&const DeepCollectionEquality().equals(other.recentExaminations, recentExaminations)&&const DeepCollectionEquality().equals(other.dueForRevision, dueForRevision));
}


@override
int get hashCode => Object.hash(runtimeType,studiedExaminations,completedExaminations,totalDetailedExaminations,completedSteps,totalSteps,const DeepCollectionEquality().hash(recentExaminations),const DeepCollectionEquality().hash(dueForRevision));

@override
String toString() {
  return 'OverallProgress(studiedExaminations: $studiedExaminations, completedExaminations: $completedExaminations, totalDetailedExaminations: $totalDetailedExaminations, completedSteps: $completedSteps, totalSteps: $totalSteps, recentExaminations: $recentExaminations, dueForRevision: $dueForRevision)';
}


}

/// @nodoc
abstract mixin class $OverallProgressCopyWith<$Res>  {
  factory $OverallProgressCopyWith(OverallProgress value, $Res Function(OverallProgress) _then) = _$OverallProgressCopyWithImpl;
@useResult
$Res call({
 int studiedExaminations, int completedExaminations, int totalDetailedExaminations, int completedSteps, int totalSteps, List<ExaminationProgress> recentExaminations, List<ExaminationProgress> dueForRevision
});




}
/// @nodoc
class _$OverallProgressCopyWithImpl<$Res>
    implements $OverallProgressCopyWith<$Res> {
  _$OverallProgressCopyWithImpl(this._self, this._then);

  final OverallProgress _self;
  final $Res Function(OverallProgress) _then;

/// Create a copy of OverallProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studiedExaminations = null,Object? completedExaminations = null,Object? totalDetailedExaminations = null,Object? completedSteps = null,Object? totalSteps = null,Object? recentExaminations = null,Object? dueForRevision = null,}) {
  return _then(OverallProgress(
studiedExaminations: null == studiedExaminations ? _self.studiedExaminations : studiedExaminations // ignore: cast_nullable_to_non_nullable
as int,completedExaminations: null == completedExaminations ? _self.completedExaminations : completedExaminations // ignore: cast_nullable_to_non_nullable
as int,totalDetailedExaminations: null == totalDetailedExaminations ? _self.totalDetailedExaminations : totalDetailedExaminations // ignore: cast_nullable_to_non_nullable
as int,completedSteps: null == completedSteps ? _self.completedSteps : completedSteps // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,recentExaminations: null == recentExaminations ? _self.recentExaminations : recentExaminations // ignore: cast_nullable_to_non_nullable
as List<ExaminationProgress>,dueForRevision: null == dueForRevision ? _self.dueForRevision : dueForRevision // ignore: cast_nullable_to_non_nullable
as List<ExaminationProgress>,
  ));
}

}


/// Adds pattern-matching-related methods to [OverallProgress].
extension OverallProgressPatterns on OverallProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverallProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverallProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverallProgress value)  $default,){
final _that = this;
switch (_that) {
case _OverallProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverallProgress value)?  $default,){
final _that = this;
switch (_that) {
case _OverallProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int studiedExaminations,  int completedExaminations,  int totalDetailedExaminations,  int completedSteps,  int totalSteps,  List<ExaminationProgress> recentExaminations,  List<ExaminationProgress> dueForRevision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverallProgress() when $default != null:
return $default(_that.studiedExaminations,_that.completedExaminations,_that.totalDetailedExaminations,_that.completedSteps,_that.totalSteps,_that.recentExaminations,_that.dueForRevision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int studiedExaminations,  int completedExaminations,  int totalDetailedExaminations,  int completedSteps,  int totalSteps,  List<ExaminationProgress> recentExaminations,  List<ExaminationProgress> dueForRevision)  $default,) {final _that = this;
switch (_that) {
case _OverallProgress():
return $default(_that.studiedExaminations,_that.completedExaminations,_that.totalDetailedExaminations,_that.completedSteps,_that.totalSteps,_that.recentExaminations,_that.dueForRevision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int studiedExaminations,  int completedExaminations,  int totalDetailedExaminations,  int completedSteps,  int totalSteps,  List<ExaminationProgress> recentExaminations,  List<ExaminationProgress> dueForRevision)?  $default,) {final _that = this;
switch (_that) {
case _OverallProgress() when $default != null:
return $default(_that.studiedExaminations,_that.completedExaminations,_that.totalDetailedExaminations,_that.completedSteps,_that.totalSteps,_that.recentExaminations,_that.dueForRevision);case _:
  return null;

}
}

}

/// @nodoc


class _OverallProgress extends OverallProgress {
  const _OverallProgress({required this.studiedExaminations, required this.completedExaminations, required this.totalDetailedExaminations, required this.completedSteps, required this.totalSteps, required  List<ExaminationProgress> recentExaminations, required  List<ExaminationProgress> dueForRevision}): _recentExaminations = recentExaminations,_dueForRevision = dueForRevision,super._();
  

@override final  int studiedExaminations;
@override final  int completedExaminations;
@override final  int totalDetailedExaminations;
@override final  int completedSteps;
@override final  int totalSteps;
 final  List<ExaminationProgress> _recentExaminations;
@override List<ExaminationProgress> get recentExaminations {
  if (_recentExaminations is EqualUnmodifiableListView) return _recentExaminations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentExaminations);
}

 final  List<ExaminationProgress> _dueForRevision;
@override List<ExaminationProgress> get dueForRevision {
  if (_dueForRevision is EqualUnmodifiableListView) return _dueForRevision;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dueForRevision);
}


/// Create a copy of OverallProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverallProgressCopyWith<_OverallProgress> get copyWith => __$OverallProgressCopyWithImpl<_OverallProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverallProgress&&(identical(other.studiedExaminations, studiedExaminations) || other.studiedExaminations == studiedExaminations)&&(identical(other.completedExaminations, completedExaminations) || other.completedExaminations == completedExaminations)&&(identical(other.totalDetailedExaminations, totalDetailedExaminations) || other.totalDetailedExaminations == totalDetailedExaminations)&&(identical(other.completedSteps, completedSteps) || other.completedSteps == completedSteps)&&(identical(other.totalSteps, totalSteps) || other.totalSteps == totalSteps)&&const DeepCollectionEquality().equals(other._recentExaminations, _recentExaminations)&&const DeepCollectionEquality().equals(other._dueForRevision, _dueForRevision));
}


@override
int get hashCode => Object.hash(runtimeType,studiedExaminations,completedExaminations,totalDetailedExaminations,completedSteps,totalSteps,const DeepCollectionEquality().hash(_recentExaminations),const DeepCollectionEquality().hash(_dueForRevision));

@override
String toString() {
  return 'OverallProgress(studiedExaminations: $studiedExaminations, completedExaminations: $completedExaminations, totalDetailedExaminations: $totalDetailedExaminations, completedSteps: $completedSteps, totalSteps: $totalSteps, recentExaminations: $recentExaminations, dueForRevision: $dueForRevision)';
}


}

/// @nodoc
abstract mixin class _$OverallProgressCopyWith<$Res> implements $OverallProgressCopyWith<$Res> {
  factory _$OverallProgressCopyWith(_OverallProgress value, $Res Function(_OverallProgress) _then) = __$OverallProgressCopyWithImpl;
@override @useResult
$Res call({
 int studiedExaminations, int completedExaminations, int totalDetailedExaminations, int completedSteps, int totalSteps, List<ExaminationProgress> recentExaminations, List<ExaminationProgress> dueForRevision
});




}
/// @nodoc
class __$OverallProgressCopyWithImpl<$Res>
    implements _$OverallProgressCopyWith<$Res> {
  __$OverallProgressCopyWithImpl(this._self, this._then);

  final _OverallProgress _self;
  final $Res Function(_OverallProgress) _then;

/// Create a copy of OverallProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studiedExaminations = null,Object? completedExaminations = null,Object? totalDetailedExaminations = null,Object? completedSteps = null,Object? totalSteps = null,Object? recentExaminations = null,Object? dueForRevision = null,}) {
  return _then(_OverallProgress(
studiedExaminations: null == studiedExaminations ? _self.studiedExaminations : studiedExaminations // ignore: cast_nullable_to_non_nullable
as int,completedExaminations: null == completedExaminations ? _self.completedExaminations : completedExaminations // ignore: cast_nullable_to_non_nullable
as int,totalDetailedExaminations: null == totalDetailedExaminations ? _self.totalDetailedExaminations : totalDetailedExaminations // ignore: cast_nullable_to_non_nullable
as int,completedSteps: null == completedSteps ? _self.completedSteps : completedSteps // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,recentExaminations: null == recentExaminations ? _self._recentExaminations : recentExaminations // ignore: cast_nullable_to_non_nullable
as List<ExaminationProgress>,dueForRevision: null == dueForRevision ? _self._dueForRevision : dueForRevision // ignore: cast_nullable_to_non_nullable
as List<ExaminationProgress>,
  ));
}


}

// dart format on
