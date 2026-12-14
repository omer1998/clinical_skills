// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'examination_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExaminationStep {

 String get id; String get examinationId; String get examinationTitle; String get sectionTitle; int get rootSectionIndex; int get sequenceIndex; int get totalStepsInExamination; String get title; String get cue; String get technique; List<String> get techniqueSteps; String? get patientPositioning; String? get examinerPositioning; String? get rationale; String? get normal; List<StepAbnormality> get abnormal; List<String> get mistakes; List<MediaItem> get media; String? get previousStepId; String? get nextStepId;
/// Create a copy of ExaminationStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationStepCopyWith<ExaminationStep> get copyWith => _$ExaminationStepCopyWithImpl<ExaminationStep>(this as ExaminationStep, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationStep&&(identical(other.id, id) || other.id == id)&&(identical(other.examinationId, examinationId) || other.examinationId == examinationId)&&(identical(other.examinationTitle, examinationTitle) || other.examinationTitle == examinationTitle)&&(identical(other.sectionTitle, sectionTitle) || other.sectionTitle == sectionTitle)&&(identical(other.rootSectionIndex, rootSectionIndex) || other.rootSectionIndex == rootSectionIndex)&&(identical(other.sequenceIndex, sequenceIndex) || other.sequenceIndex == sequenceIndex)&&(identical(other.totalStepsInExamination, totalStepsInExamination) || other.totalStepsInExamination == totalStepsInExamination)&&(identical(other.title, title) || other.title == title)&&(identical(other.cue, cue) || other.cue == cue)&&(identical(other.technique, technique) || other.technique == technique)&&const DeepCollectionEquality().equals(other.techniqueSteps, techniqueSteps)&&(identical(other.patientPositioning, patientPositioning) || other.patientPositioning == patientPositioning)&&(identical(other.examinerPositioning, examinerPositioning) || other.examinerPositioning == examinerPositioning)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.normal, normal) || other.normal == normal)&&const DeepCollectionEquality().equals(other.abnormal, abnormal)&&const DeepCollectionEquality().equals(other.mistakes, mistakes)&&const DeepCollectionEquality().equals(other.media, media)&&(identical(other.previousStepId, previousStepId) || other.previousStepId == previousStepId)&&(identical(other.nextStepId, nextStepId) || other.nextStepId == nextStepId));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,examinationId,examinationTitle,sectionTitle,rootSectionIndex,sequenceIndex,totalStepsInExamination,title,cue,technique,const DeepCollectionEquality().hash(techniqueSteps),patientPositioning,examinerPositioning,rationale,normal,const DeepCollectionEquality().hash(abnormal),const DeepCollectionEquality().hash(mistakes),const DeepCollectionEquality().hash(media),previousStepId,nextStepId]);

@override
String toString() {
  return 'ExaminationStep(id: $id, examinationId: $examinationId, examinationTitle: $examinationTitle, sectionTitle: $sectionTitle, rootSectionIndex: $rootSectionIndex, sequenceIndex: $sequenceIndex, totalStepsInExamination: $totalStepsInExamination, title: $title, cue: $cue, technique: $technique, techniqueSteps: $techniqueSteps, patientPositioning: $patientPositioning, examinerPositioning: $examinerPositioning, rationale: $rationale, normal: $normal, abnormal: $abnormal, mistakes: $mistakes, media: $media, previousStepId: $previousStepId, nextStepId: $nextStepId)';
}


}

/// @nodoc
abstract mixin class $ExaminationStepCopyWith<$Res>  {
  factory $ExaminationStepCopyWith(ExaminationStep value, $Res Function(ExaminationStep) _then) = _$ExaminationStepCopyWithImpl;
@useResult
$Res call({
 String id, String examinationId, String examinationTitle, String sectionTitle, int rootSectionIndex, int sequenceIndex, int totalStepsInExamination, String title, String cue, String technique, List<String> techniqueSteps, String? patientPositioning, String? examinerPositioning, String? rationale, String? normal, List<StepAbnormality> abnormal, List<String> mistakes, List<MediaItem> media, String? previousStepId, String? nextStepId
});




}
/// @nodoc
class _$ExaminationStepCopyWithImpl<$Res>
    implements $ExaminationStepCopyWith<$Res> {
  _$ExaminationStepCopyWithImpl(this._self, this._then);

  final ExaminationStep _self;
  final $Res Function(ExaminationStep) _then;

/// Create a copy of ExaminationStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? examinationId = null,Object? examinationTitle = null,Object? sectionTitle = null,Object? rootSectionIndex = null,Object? sequenceIndex = null,Object? totalStepsInExamination = null,Object? title = null,Object? cue = null,Object? technique = null,Object? techniqueSteps = null,Object? patientPositioning = freezed,Object? examinerPositioning = freezed,Object? rationale = freezed,Object? normal = freezed,Object? abnormal = null,Object? mistakes = null,Object? media = null,Object? previousStepId = freezed,Object? nextStepId = freezed,}) {
  return _then(ExaminationStep(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,examinationId: null == examinationId ? _self.examinationId : examinationId // ignore: cast_nullable_to_non_nullable
as String,examinationTitle: null == examinationTitle ? _self.examinationTitle : examinationTitle // ignore: cast_nullable_to_non_nullable
as String,sectionTitle: null == sectionTitle ? _self.sectionTitle : sectionTitle // ignore: cast_nullable_to_non_nullable
as String,rootSectionIndex: null == rootSectionIndex ? _self.rootSectionIndex : rootSectionIndex // ignore: cast_nullable_to_non_nullable
as int,sequenceIndex: null == sequenceIndex ? _self.sequenceIndex : sequenceIndex // ignore: cast_nullable_to_non_nullable
as int,totalStepsInExamination: null == totalStepsInExamination ? _self.totalStepsInExamination : totalStepsInExamination // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cue: null == cue ? _self.cue : cue // ignore: cast_nullable_to_non_nullable
as String,technique: null == technique ? _self.technique : technique // ignore: cast_nullable_to_non_nullable
as String,techniqueSteps: null == techniqueSteps ? _self.techniqueSteps : techniqueSteps // ignore: cast_nullable_to_non_nullable
as List<String>,patientPositioning: freezed == patientPositioning ? _self.patientPositioning : patientPositioning // ignore: cast_nullable_to_non_nullable
as String?,examinerPositioning: freezed == examinerPositioning ? _self.examinerPositioning : examinerPositioning // ignore: cast_nullable_to_non_nullable
as String?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,normal: freezed == normal ? _self.normal : normal // ignore: cast_nullable_to_non_nullable
as String?,abnormal: null == abnormal ? _self.abnormal : abnormal // ignore: cast_nullable_to_non_nullable
as List<StepAbnormality>,mistakes: null == mistakes ? _self.mistakes : mistakes // ignore: cast_nullable_to_non_nullable
as List<String>,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,previousStepId: freezed == previousStepId ? _self.previousStepId : previousStepId // ignore: cast_nullable_to_non_nullable
as String?,nextStepId: freezed == nextStepId ? _self.nextStepId : nextStepId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationStep].
extension ExaminationStepPatterns on ExaminationStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationStep value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationStep value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String examinationId,  String examinationTitle,  String sectionTitle,  int rootSectionIndex,  int sequenceIndex,  int totalStepsInExamination,  String title,  String cue,  String technique,  List<String> techniqueSteps,  String? patientPositioning,  String? examinerPositioning,  String? rationale,  String? normal,  List<StepAbnormality> abnormal,  List<String> mistakes,  List<MediaItem> media,  String? previousStepId,  String? nextStepId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationStep() when $default != null:
return $default(_that.id,_that.examinationId,_that.examinationTitle,_that.sectionTitle,_that.rootSectionIndex,_that.sequenceIndex,_that.totalStepsInExamination,_that.title,_that.cue,_that.technique,_that.techniqueSteps,_that.patientPositioning,_that.examinerPositioning,_that.rationale,_that.normal,_that.abnormal,_that.mistakes,_that.media,_that.previousStepId,_that.nextStepId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String examinationId,  String examinationTitle,  String sectionTitle,  int rootSectionIndex,  int sequenceIndex,  int totalStepsInExamination,  String title,  String cue,  String technique,  List<String> techniqueSteps,  String? patientPositioning,  String? examinerPositioning,  String? rationale,  String? normal,  List<StepAbnormality> abnormal,  List<String> mistakes,  List<MediaItem> media,  String? previousStepId,  String? nextStepId)  $default,) {final _that = this;
switch (_that) {
case _ExaminationStep():
return $default(_that.id,_that.examinationId,_that.examinationTitle,_that.sectionTitle,_that.rootSectionIndex,_that.sequenceIndex,_that.totalStepsInExamination,_that.title,_that.cue,_that.technique,_that.techniqueSteps,_that.patientPositioning,_that.examinerPositioning,_that.rationale,_that.normal,_that.abnormal,_that.mistakes,_that.media,_that.previousStepId,_that.nextStepId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String examinationId,  String examinationTitle,  String sectionTitle,  int rootSectionIndex,  int sequenceIndex,  int totalStepsInExamination,  String title,  String cue,  String technique,  List<String> techniqueSteps,  String? patientPositioning,  String? examinerPositioning,  String? rationale,  String? normal,  List<StepAbnormality> abnormal,  List<String> mistakes,  List<MediaItem> media,  String? previousStepId,  String? nextStepId)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationStep() when $default != null:
return $default(_that.id,_that.examinationId,_that.examinationTitle,_that.sectionTitle,_that.rootSectionIndex,_that.sequenceIndex,_that.totalStepsInExamination,_that.title,_that.cue,_that.technique,_that.techniqueSteps,_that.patientPositioning,_that.examinerPositioning,_that.rationale,_that.normal,_that.abnormal,_that.mistakes,_that.media,_that.previousStepId,_that.nextStepId);case _:
  return null;

}
}

}

/// @nodoc


class _ExaminationStep implements ExaminationStep {
  const _ExaminationStep({required this.id, required this.examinationId, required this.examinationTitle, required this.sectionTitle, required this.rootSectionIndex, required this.sequenceIndex, required this.totalStepsInExamination, required this.title, required this.cue, required this.technique, required  List<String> techniqueSteps, this.patientPositioning, this.examinerPositioning, this.rationale, this.normal, required  List<StepAbnormality> abnormal, required  List<String> mistakes, required  List<MediaItem> media, this.previousStepId, this.nextStepId}): _techniqueSteps = techniqueSteps,_abnormal = abnormal,_mistakes = mistakes,_media = media;
  

@override final  String id;
@override final  String examinationId;
@override final  String examinationTitle;
@override final  String sectionTitle;
@override final  int rootSectionIndex;
@override final  int sequenceIndex;
@override final  int totalStepsInExamination;
@override final  String title;
@override final  String cue;
@override final  String technique;
 final  List<String> _techniqueSteps;
@override List<String> get techniqueSteps {
  if (_techniqueSteps is EqualUnmodifiableListView) return _techniqueSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_techniqueSteps);
}

@override final  String? patientPositioning;
@override final  String? examinerPositioning;
@override final  String? rationale;
@override final  String? normal;
 final  List<StepAbnormality> _abnormal;
@override List<StepAbnormality> get abnormal {
  if (_abnormal is EqualUnmodifiableListView) return _abnormal;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abnormal);
}

 final  List<String> _mistakes;
@override List<String> get mistakes {
  if (_mistakes is EqualUnmodifiableListView) return _mistakes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mistakes);
}

 final  List<MediaItem> _media;
@override List<MediaItem> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override final  String? previousStepId;
@override final  String? nextStepId;

/// Create a copy of ExaminationStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationStepCopyWith<_ExaminationStep> get copyWith => __$ExaminationStepCopyWithImpl<_ExaminationStep>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationStep&&(identical(other.id, id) || other.id == id)&&(identical(other.examinationId, examinationId) || other.examinationId == examinationId)&&(identical(other.examinationTitle, examinationTitle) || other.examinationTitle == examinationTitle)&&(identical(other.sectionTitle, sectionTitle) || other.sectionTitle == sectionTitle)&&(identical(other.rootSectionIndex, rootSectionIndex) || other.rootSectionIndex == rootSectionIndex)&&(identical(other.sequenceIndex, sequenceIndex) || other.sequenceIndex == sequenceIndex)&&(identical(other.totalStepsInExamination, totalStepsInExamination) || other.totalStepsInExamination == totalStepsInExamination)&&(identical(other.title, title) || other.title == title)&&(identical(other.cue, cue) || other.cue == cue)&&(identical(other.technique, technique) || other.technique == technique)&&const DeepCollectionEquality().equals(other._techniqueSteps, _techniqueSteps)&&(identical(other.patientPositioning, patientPositioning) || other.patientPositioning == patientPositioning)&&(identical(other.examinerPositioning, examinerPositioning) || other.examinerPositioning == examinerPositioning)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.normal, normal) || other.normal == normal)&&const DeepCollectionEquality().equals(other._abnormal, _abnormal)&&const DeepCollectionEquality().equals(other._mistakes, _mistakes)&&const DeepCollectionEquality().equals(other._media, _media)&&(identical(other.previousStepId, previousStepId) || other.previousStepId == previousStepId)&&(identical(other.nextStepId, nextStepId) || other.nextStepId == nextStepId));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,examinationId,examinationTitle,sectionTitle,rootSectionIndex,sequenceIndex,totalStepsInExamination,title,cue,technique,const DeepCollectionEquality().hash(_techniqueSteps),patientPositioning,examinerPositioning,rationale,normal,const DeepCollectionEquality().hash(_abnormal),const DeepCollectionEquality().hash(_mistakes),const DeepCollectionEquality().hash(_media),previousStepId,nextStepId]);

@override
String toString() {
  return 'ExaminationStep(id: $id, examinationId: $examinationId, examinationTitle: $examinationTitle, sectionTitle: $sectionTitle, rootSectionIndex: $rootSectionIndex, sequenceIndex: $sequenceIndex, totalStepsInExamination: $totalStepsInExamination, title: $title, cue: $cue, technique: $technique, techniqueSteps: $techniqueSteps, patientPositioning: $patientPositioning, examinerPositioning: $examinerPositioning, rationale: $rationale, normal: $normal, abnormal: $abnormal, mistakes: $mistakes, media: $media, previousStepId: $previousStepId, nextStepId: $nextStepId)';
}


}

/// @nodoc
abstract mixin class _$ExaminationStepCopyWith<$Res> implements $ExaminationStepCopyWith<$Res> {
  factory _$ExaminationStepCopyWith(_ExaminationStep value, $Res Function(_ExaminationStep) _then) = __$ExaminationStepCopyWithImpl;
@override @useResult
$Res call({
 String id, String examinationId, String examinationTitle, String sectionTitle, int rootSectionIndex, int sequenceIndex, int totalStepsInExamination, String title, String cue, String technique, List<String> techniqueSteps, String? patientPositioning, String? examinerPositioning, String? rationale, String? normal, List<StepAbnormality> abnormal, List<String> mistakes, List<MediaItem> media, String? previousStepId, String? nextStepId
});




}
/// @nodoc
class __$ExaminationStepCopyWithImpl<$Res>
    implements _$ExaminationStepCopyWith<$Res> {
  __$ExaminationStepCopyWithImpl(this._self, this._then);

  final _ExaminationStep _self;
  final $Res Function(_ExaminationStep) _then;

/// Create a copy of ExaminationStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? examinationId = null,Object? examinationTitle = null,Object? sectionTitle = null,Object? rootSectionIndex = null,Object? sequenceIndex = null,Object? totalStepsInExamination = null,Object? title = null,Object? cue = null,Object? technique = null,Object? techniqueSteps = null,Object? patientPositioning = freezed,Object? examinerPositioning = freezed,Object? rationale = freezed,Object? normal = freezed,Object? abnormal = null,Object? mistakes = null,Object? media = null,Object? previousStepId = freezed,Object? nextStepId = freezed,}) {
  return _then(_ExaminationStep(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,examinationId: null == examinationId ? _self.examinationId : examinationId // ignore: cast_nullable_to_non_nullable
as String,examinationTitle: null == examinationTitle ? _self.examinationTitle : examinationTitle // ignore: cast_nullable_to_non_nullable
as String,sectionTitle: null == sectionTitle ? _self.sectionTitle : sectionTitle // ignore: cast_nullable_to_non_nullable
as String,rootSectionIndex: null == rootSectionIndex ? _self.rootSectionIndex : rootSectionIndex // ignore: cast_nullable_to_non_nullable
as int,sequenceIndex: null == sequenceIndex ? _self.sequenceIndex : sequenceIndex // ignore: cast_nullable_to_non_nullable
as int,totalStepsInExamination: null == totalStepsInExamination ? _self.totalStepsInExamination : totalStepsInExamination // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cue: null == cue ? _self.cue : cue // ignore: cast_nullable_to_non_nullable
as String,technique: null == technique ? _self.technique : technique // ignore: cast_nullable_to_non_nullable
as String,techniqueSteps: null == techniqueSteps ? _self._techniqueSteps : techniqueSteps // ignore: cast_nullable_to_non_nullable
as List<String>,patientPositioning: freezed == patientPositioning ? _self.patientPositioning : patientPositioning // ignore: cast_nullable_to_non_nullable
as String?,examinerPositioning: freezed == examinerPositioning ? _self.examinerPositioning : examinerPositioning // ignore: cast_nullable_to_non_nullable
as String?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,normal: freezed == normal ? _self.normal : normal // ignore: cast_nullable_to_non_nullable
as String?,abnormal: null == abnormal ? _self._abnormal : abnormal // ignore: cast_nullable_to_non_nullable
as List<StepAbnormality>,mistakes: null == mistakes ? _self._mistakes : mistakes // ignore: cast_nullable_to_non_nullable
as List<String>,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,previousStepId: freezed == previousStepId ? _self.previousStepId : previousStepId // ignore: cast_nullable_to_non_nullable
as String?,nextStepId: freezed == nextStepId ? _self.nextStepId : nextStepId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
