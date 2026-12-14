// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'examination_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InterpretationFinding {

 String get id; String get finding; FindingCategory get category; String get significance; String? get linkedSignId;
/// Create a copy of InterpretationFinding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InterpretationFindingCopyWith<InterpretationFinding> get copyWith => _$InterpretationFindingCopyWithImpl<InterpretationFinding>(this as InterpretationFinding, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InterpretationFinding&&(identical(other.id, id) || other.id == id)&&(identical(other.finding, finding) || other.finding == finding)&&(identical(other.category, category) || other.category == category)&&(identical(other.significance, significance) || other.significance == significance)&&(identical(other.linkedSignId, linkedSignId) || other.linkedSignId == linkedSignId));
}


@override
int get hashCode => Object.hash(runtimeType,id,finding,category,significance,linkedSignId);

@override
String toString() {
  return 'InterpretationFinding(id: $id, finding: $finding, category: $category, significance: $significance, linkedSignId: $linkedSignId)';
}


}

/// @nodoc
abstract mixin class $InterpretationFindingCopyWith<$Res>  {
  factory $InterpretationFindingCopyWith(InterpretationFinding value, $Res Function(InterpretationFinding) _then) = _$InterpretationFindingCopyWithImpl;
@useResult
$Res call({
 String id, String finding, FindingCategory category, String significance, String? linkedSignId
});




}
/// @nodoc
class _$InterpretationFindingCopyWithImpl<$Res>
    implements $InterpretationFindingCopyWith<$Res> {
  _$InterpretationFindingCopyWithImpl(this._self, this._then);

  final InterpretationFinding _self;
  final $Res Function(InterpretationFinding) _then;

/// Create a copy of InterpretationFinding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? finding = null,Object? category = null,Object? significance = null,Object? linkedSignId = freezed,}) {
  return _then(InterpretationFinding(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,finding: null == finding ? _self.finding : finding // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FindingCategory,significance: null == significance ? _self.significance : significance // ignore: cast_nullable_to_non_nullable
as String,linkedSignId: freezed == linkedSignId ? _self.linkedSignId : linkedSignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InterpretationFinding].
extension InterpretationFindingPatterns on InterpretationFinding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InterpretationFinding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InterpretationFinding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InterpretationFinding value)  $default,){
final _that = this;
switch (_that) {
case _InterpretationFinding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InterpretationFinding value)?  $default,){
final _that = this;
switch (_that) {
case _InterpretationFinding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String finding,  FindingCategory category,  String significance,  String? linkedSignId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InterpretationFinding() when $default != null:
return $default(_that.id,_that.finding,_that.category,_that.significance,_that.linkedSignId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String finding,  FindingCategory category,  String significance,  String? linkedSignId)  $default,) {final _that = this;
switch (_that) {
case _InterpretationFinding():
return $default(_that.id,_that.finding,_that.category,_that.significance,_that.linkedSignId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String finding,  FindingCategory category,  String significance,  String? linkedSignId)?  $default,) {final _that = this;
switch (_that) {
case _InterpretationFinding() when $default != null:
return $default(_that.id,_that.finding,_that.category,_that.significance,_that.linkedSignId);case _:
  return null;

}
}

}

/// @nodoc


class _InterpretationFinding implements InterpretationFinding {
  const _InterpretationFinding({required this.id, required this.finding, required this.category, required this.significance, this.linkedSignId});
  

@override final  String id;
@override final  String finding;
@override final  FindingCategory category;
@override final  String significance;
@override final  String? linkedSignId;

/// Create a copy of InterpretationFinding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InterpretationFindingCopyWith<_InterpretationFinding> get copyWith => __$InterpretationFindingCopyWithImpl<_InterpretationFinding>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InterpretationFinding&&(identical(other.id, id) || other.id == id)&&(identical(other.finding, finding) || other.finding == finding)&&(identical(other.category, category) || other.category == category)&&(identical(other.significance, significance) || other.significance == significance)&&(identical(other.linkedSignId, linkedSignId) || other.linkedSignId == linkedSignId));
}


@override
int get hashCode => Object.hash(runtimeType,id,finding,category,significance,linkedSignId);

@override
String toString() {
  return 'InterpretationFinding(id: $id, finding: $finding, category: $category, significance: $significance, linkedSignId: $linkedSignId)';
}


}

/// @nodoc
abstract mixin class _$InterpretationFindingCopyWith<$Res> implements $InterpretationFindingCopyWith<$Res> {
  factory _$InterpretationFindingCopyWith(_InterpretationFinding value, $Res Function(_InterpretationFinding) _then) = __$InterpretationFindingCopyWithImpl;
@override @useResult
$Res call({
 String id, String finding, FindingCategory category, String significance, String? linkedSignId
});




}
/// @nodoc
class __$InterpretationFindingCopyWithImpl<$Res>
    implements _$InterpretationFindingCopyWith<$Res> {
  __$InterpretationFindingCopyWithImpl(this._self, this._then);

  final _InterpretationFinding _self;
  final $Res Function(_InterpretationFinding) _then;

/// Create a copy of InterpretationFinding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? finding = null,Object? category = null,Object? significance = null,Object? linkedSignId = freezed,}) {
  return _then(_InterpretationFinding(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,finding: null == finding ? _self.finding : finding // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FindingCategory,significance: null == significance ? _self.significance : significance // ignore: cast_nullable_to_non_nullable
as String,linkedSignId: freezed == linkedSignId ? _self.linkedSignId : linkedSignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ExaminationDetail {

 String get id; String get systemId; String get systemName; String get title; String get description; String get clinicalPurpose; int get estimatedMinutes; Difficulty get difficulty; bool get isFocused; ReviewStatus get reviewStatus; List<String> get equipment; List<String> get learningObjectives; List<InterpretationFinding> get interpretationFindings; List<String> get completionSteps; int get stepCount;
/// Create a copy of ExaminationDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationDetailCopyWith<ExaminationDetail> get copyWith => _$ExaminationDetailCopyWithImpl<ExaminationDetail>(this as ExaminationDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.clinicalPurpose, clinicalPurpose) || other.clinicalPurpose == clinicalPurpose)&&(identical(other.estimatedMinutes, estimatedMinutes) || other.estimatedMinutes == estimatedMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.isFocused, isFocused) || other.isFocused == isFocused)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&const DeepCollectionEquality().equals(other.equipment, equipment)&&const DeepCollectionEquality().equals(other.learningObjectives, learningObjectives)&&const DeepCollectionEquality().equals(other.interpretationFindings, interpretationFindings)&&const DeepCollectionEquality().equals(other.completionSteps, completionSteps)&&(identical(other.stepCount, stepCount) || other.stepCount == stepCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,title,description,clinicalPurpose,estimatedMinutes,difficulty,isFocused,reviewStatus,const DeepCollectionEquality().hash(equipment),const DeepCollectionEquality().hash(learningObjectives),const DeepCollectionEquality().hash(interpretationFindings),const DeepCollectionEquality().hash(completionSteps),stepCount);

@override
String toString() {
  return 'ExaminationDetail(id: $id, systemId: $systemId, systemName: $systemName, title: $title, description: $description, clinicalPurpose: $clinicalPurpose, estimatedMinutes: $estimatedMinutes, difficulty: $difficulty, isFocused: $isFocused, reviewStatus: $reviewStatus, equipment: $equipment, learningObjectives: $learningObjectives, interpretationFindings: $interpretationFindings, completionSteps: $completionSteps, stepCount: $stepCount)';
}


}

/// @nodoc
abstract mixin class $ExaminationDetailCopyWith<$Res>  {
  factory $ExaminationDetailCopyWith(ExaminationDetail value, $Res Function(ExaminationDetail) _then) = _$ExaminationDetailCopyWithImpl;
@useResult
$Res call({
 String id, String systemId, String systemName, String title, String description, String clinicalPurpose, int estimatedMinutes, Difficulty difficulty, bool isFocused, ReviewStatus reviewStatus, List<String> equipment, List<String> learningObjectives, List<InterpretationFinding> interpretationFindings, List<String> completionSteps, int stepCount
});




}
/// @nodoc
class _$ExaminationDetailCopyWithImpl<$Res>
    implements $ExaminationDetailCopyWith<$Res> {
  _$ExaminationDetailCopyWithImpl(this._self, this._then);

  final ExaminationDetail _self;
  final $Res Function(ExaminationDetail) _then;

/// Create a copy of ExaminationDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? title = null,Object? description = null,Object? clinicalPurpose = null,Object? estimatedMinutes = null,Object? difficulty = null,Object? isFocused = null,Object? reviewStatus = null,Object? equipment = null,Object? learningObjectives = null,Object? interpretationFindings = null,Object? completionSteps = null,Object? stepCount = null,}) {
  return _then(ExaminationDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,clinicalPurpose: null == clinicalPurpose ? _self.clinicalPurpose : clinicalPurpose // ignore: cast_nullable_to_non_nullable
as String,estimatedMinutes: null == estimatedMinutes ? _self.estimatedMinutes : estimatedMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,isFocused: null == isFocused ? _self.isFocused : isFocused // ignore: cast_nullable_to_non_nullable
as bool,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,equipment: null == equipment ? _self.equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>,learningObjectives: null == learningObjectives ? _self.learningObjectives : learningObjectives // ignore: cast_nullable_to_non_nullable
as List<String>,interpretationFindings: null == interpretationFindings ? _self.interpretationFindings : interpretationFindings // ignore: cast_nullable_to_non_nullable
as List<InterpretationFinding>,completionSteps: null == completionSteps ? _self.completionSteps : completionSteps // ignore: cast_nullable_to_non_nullable
as List<String>,stepCount: null == stepCount ? _self.stepCount : stepCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationDetail].
extension ExaminationDetailPatterns on ExaminationDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationDetail value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String title,  String description,  String clinicalPurpose,  int estimatedMinutes,  Difficulty difficulty,  bool isFocused,  ReviewStatus reviewStatus,  List<String> equipment,  List<String> learningObjectives,  List<InterpretationFinding> interpretationFindings,  List<String> completionSteps,  int stepCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationDetail() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.title,_that.description,_that.clinicalPurpose,_that.estimatedMinutes,_that.difficulty,_that.isFocused,_that.reviewStatus,_that.equipment,_that.learningObjectives,_that.interpretationFindings,_that.completionSteps,_that.stepCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String title,  String description,  String clinicalPurpose,  int estimatedMinutes,  Difficulty difficulty,  bool isFocused,  ReviewStatus reviewStatus,  List<String> equipment,  List<String> learningObjectives,  List<InterpretationFinding> interpretationFindings,  List<String> completionSteps,  int stepCount)  $default,) {final _that = this;
switch (_that) {
case _ExaminationDetail():
return $default(_that.id,_that.systemId,_that.systemName,_that.title,_that.description,_that.clinicalPurpose,_that.estimatedMinutes,_that.difficulty,_that.isFocused,_that.reviewStatus,_that.equipment,_that.learningObjectives,_that.interpretationFindings,_that.completionSteps,_that.stepCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String systemId,  String systemName,  String title,  String description,  String clinicalPurpose,  int estimatedMinutes,  Difficulty difficulty,  bool isFocused,  ReviewStatus reviewStatus,  List<String> equipment,  List<String> learningObjectives,  List<InterpretationFinding> interpretationFindings,  List<String> completionSteps,  int stepCount)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationDetail() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.title,_that.description,_that.clinicalPurpose,_that.estimatedMinutes,_that.difficulty,_that.isFocused,_that.reviewStatus,_that.equipment,_that.learningObjectives,_that.interpretationFindings,_that.completionSteps,_that.stepCount);case _:
  return null;

}
}

}

/// @nodoc


class _ExaminationDetail extends ExaminationDetail {
  const _ExaminationDetail({required this.id, required this.systemId, required this.systemName, required this.title, required this.description, required this.clinicalPurpose, required this.estimatedMinutes, required this.difficulty, required this.isFocused, required this.reviewStatus, required  List<String> equipment, required  List<String> learningObjectives, required  List<InterpretationFinding> interpretationFindings, required  List<String> completionSteps, required this.stepCount}): _equipment = equipment,_learningObjectives = learningObjectives,_interpretationFindings = interpretationFindings,_completionSteps = completionSteps,super._();
  

@override final  String id;
@override final  String systemId;
@override final  String systemName;
@override final  String title;
@override final  String description;
@override final  String clinicalPurpose;
@override final  int estimatedMinutes;
@override final  Difficulty difficulty;
@override final  bool isFocused;
@override final  ReviewStatus reviewStatus;
 final  List<String> _equipment;
@override List<String> get equipment {
  if (_equipment is EqualUnmodifiableListView) return _equipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipment);
}

 final  List<String> _learningObjectives;
@override List<String> get learningObjectives {
  if (_learningObjectives is EqualUnmodifiableListView) return _learningObjectives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_learningObjectives);
}

 final  List<InterpretationFinding> _interpretationFindings;
@override List<InterpretationFinding> get interpretationFindings {
  if (_interpretationFindings is EqualUnmodifiableListView) return _interpretationFindings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interpretationFindings);
}

 final  List<String> _completionSteps;
@override List<String> get completionSteps {
  if (_completionSteps is EqualUnmodifiableListView) return _completionSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completionSteps);
}

@override final  int stepCount;

/// Create a copy of ExaminationDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationDetailCopyWith<_ExaminationDetail> get copyWith => __$ExaminationDetailCopyWithImpl<_ExaminationDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.clinicalPurpose, clinicalPurpose) || other.clinicalPurpose == clinicalPurpose)&&(identical(other.estimatedMinutes, estimatedMinutes) || other.estimatedMinutes == estimatedMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.isFocused, isFocused) || other.isFocused == isFocused)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&const DeepCollectionEquality().equals(other._equipment, _equipment)&&const DeepCollectionEquality().equals(other._learningObjectives, _learningObjectives)&&const DeepCollectionEquality().equals(other._interpretationFindings, _interpretationFindings)&&const DeepCollectionEquality().equals(other._completionSteps, _completionSteps)&&(identical(other.stepCount, stepCount) || other.stepCount == stepCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,title,description,clinicalPurpose,estimatedMinutes,difficulty,isFocused,reviewStatus,const DeepCollectionEquality().hash(_equipment),const DeepCollectionEquality().hash(_learningObjectives),const DeepCollectionEquality().hash(_interpretationFindings),const DeepCollectionEquality().hash(_completionSteps),stepCount);

@override
String toString() {
  return 'ExaminationDetail(id: $id, systemId: $systemId, systemName: $systemName, title: $title, description: $description, clinicalPurpose: $clinicalPurpose, estimatedMinutes: $estimatedMinutes, difficulty: $difficulty, isFocused: $isFocused, reviewStatus: $reviewStatus, equipment: $equipment, learningObjectives: $learningObjectives, interpretationFindings: $interpretationFindings, completionSteps: $completionSteps, stepCount: $stepCount)';
}


}

/// @nodoc
abstract mixin class _$ExaminationDetailCopyWith<$Res> implements $ExaminationDetailCopyWith<$Res> {
  factory _$ExaminationDetailCopyWith(_ExaminationDetail value, $Res Function(_ExaminationDetail) _then) = __$ExaminationDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String systemId, String systemName, String title, String description, String clinicalPurpose, int estimatedMinutes, Difficulty difficulty, bool isFocused, ReviewStatus reviewStatus, List<String> equipment, List<String> learningObjectives, List<InterpretationFinding> interpretationFindings, List<String> completionSteps, int stepCount
});




}
/// @nodoc
class __$ExaminationDetailCopyWithImpl<$Res>
    implements _$ExaminationDetailCopyWith<$Res> {
  __$ExaminationDetailCopyWithImpl(this._self, this._then);

  final _ExaminationDetail _self;
  final $Res Function(_ExaminationDetail) _then;

/// Create a copy of ExaminationDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? title = null,Object? description = null,Object? clinicalPurpose = null,Object? estimatedMinutes = null,Object? difficulty = null,Object? isFocused = null,Object? reviewStatus = null,Object? equipment = null,Object? learningObjectives = null,Object? interpretationFindings = null,Object? completionSteps = null,Object? stepCount = null,}) {
  return _then(_ExaminationDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,clinicalPurpose: null == clinicalPurpose ? _self.clinicalPurpose : clinicalPurpose // ignore: cast_nullable_to_non_nullable
as String,estimatedMinutes: null == estimatedMinutes ? _self.estimatedMinutes : estimatedMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,isFocused: null == isFocused ? _self.isFocused : isFocused // ignore: cast_nullable_to_non_nullable
as bool,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,equipment: null == equipment ? _self._equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>,learningObjectives: null == learningObjectives ? _self._learningObjectives : learningObjectives // ignore: cast_nullable_to_non_nullable
as List<String>,interpretationFindings: null == interpretationFindings ? _self._interpretationFindings : interpretationFindings // ignore: cast_nullable_to_non_nullable
as List<InterpretationFinding>,completionSteps: null == completionSteps ? _self._completionSteps : completionSteps // ignore: cast_nullable_to_non_nullable
as List<String>,stepCount: null == stepCount ? _self.stepCount : stepCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
