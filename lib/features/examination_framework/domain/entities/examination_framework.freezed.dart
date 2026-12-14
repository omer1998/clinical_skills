// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'examination_framework.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FrameworkStepRef {

 String get id; int get sequenceIndex; String get title; String get revisionCue; bool get hasMedia;
/// Create a copy of FrameworkStepRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrameworkStepRefCopyWith<FrameworkStepRef> get copyWith => _$FrameworkStepRefCopyWithImpl<FrameworkStepRef>(this as FrameworkStepRef, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrameworkStepRef&&(identical(other.id, id) || other.id == id)&&(identical(other.sequenceIndex, sequenceIndex) || other.sequenceIndex == sequenceIndex)&&(identical(other.title, title) || other.title == title)&&(identical(other.revisionCue, revisionCue) || other.revisionCue == revisionCue)&&(identical(other.hasMedia, hasMedia) || other.hasMedia == hasMedia));
}


@override
int get hashCode => Object.hash(runtimeType,id,sequenceIndex,title,revisionCue,hasMedia);

@override
String toString() {
  return 'FrameworkStepRef(id: $id, sequenceIndex: $sequenceIndex, title: $title, revisionCue: $revisionCue, hasMedia: $hasMedia)';
}


}

/// @nodoc
abstract mixin class $FrameworkStepRefCopyWith<$Res>  {
  factory $FrameworkStepRefCopyWith(FrameworkStepRef value, $Res Function(FrameworkStepRef) _then) = _$FrameworkStepRefCopyWithImpl;
@useResult
$Res call({
 String id, int sequenceIndex, String title, String revisionCue, bool hasMedia
});




}
/// @nodoc
class _$FrameworkStepRefCopyWithImpl<$Res>
    implements $FrameworkStepRefCopyWith<$Res> {
  _$FrameworkStepRefCopyWithImpl(this._self, this._then);

  final FrameworkStepRef _self;
  final $Res Function(FrameworkStepRef) _then;

/// Create a copy of FrameworkStepRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sequenceIndex = null,Object? title = null,Object? revisionCue = null,Object? hasMedia = null,}) {
  return _then(FrameworkStepRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sequenceIndex: null == sequenceIndex ? _self.sequenceIndex : sequenceIndex // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,revisionCue: null == revisionCue ? _self.revisionCue : revisionCue // ignore: cast_nullable_to_non_nullable
as String,hasMedia: null == hasMedia ? _self.hasMedia : hasMedia // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FrameworkStepRef].
extension FrameworkStepRefPatterns on FrameworkStepRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FrameworkStepRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FrameworkStepRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrameworkStepRef value)  $default,){
final _that = this;
switch (_that) {
case _FrameworkStepRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrameworkStepRef value)?  $default,){
final _that = this;
switch (_that) {
case _FrameworkStepRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int sequenceIndex,  String title,  String revisionCue,  bool hasMedia)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FrameworkStepRef() when $default != null:
return $default(_that.id,_that.sequenceIndex,_that.title,_that.revisionCue,_that.hasMedia);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int sequenceIndex,  String title,  String revisionCue,  bool hasMedia)  $default,) {final _that = this;
switch (_that) {
case _FrameworkStepRef():
return $default(_that.id,_that.sequenceIndex,_that.title,_that.revisionCue,_that.hasMedia);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int sequenceIndex,  String title,  String revisionCue,  bool hasMedia)?  $default,) {final _that = this;
switch (_that) {
case _FrameworkStepRef() when $default != null:
return $default(_that.id,_that.sequenceIndex,_that.title,_that.revisionCue,_that.hasMedia);case _:
  return null;

}
}

}

/// @nodoc


class _FrameworkStepRef implements FrameworkStepRef {
  const _FrameworkStepRef({required this.id, required this.sequenceIndex, required this.title, required this.revisionCue, required this.hasMedia});
  

@override final  String id;
@override final  int sequenceIndex;
@override final  String title;
@override final  String revisionCue;
@override final  bool hasMedia;

/// Create a copy of FrameworkStepRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrameworkStepRefCopyWith<_FrameworkStepRef> get copyWith => __$FrameworkStepRefCopyWithImpl<_FrameworkStepRef>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrameworkStepRef&&(identical(other.id, id) || other.id == id)&&(identical(other.sequenceIndex, sequenceIndex) || other.sequenceIndex == sequenceIndex)&&(identical(other.title, title) || other.title == title)&&(identical(other.revisionCue, revisionCue) || other.revisionCue == revisionCue)&&(identical(other.hasMedia, hasMedia) || other.hasMedia == hasMedia));
}


@override
int get hashCode => Object.hash(runtimeType,id,sequenceIndex,title,revisionCue,hasMedia);

@override
String toString() {
  return 'FrameworkStepRef(id: $id, sequenceIndex: $sequenceIndex, title: $title, revisionCue: $revisionCue, hasMedia: $hasMedia)';
}


}

/// @nodoc
abstract mixin class _$FrameworkStepRefCopyWith<$Res> implements $FrameworkStepRefCopyWith<$Res> {
  factory _$FrameworkStepRefCopyWith(_FrameworkStepRef value, $Res Function(_FrameworkStepRef) _then) = __$FrameworkStepRefCopyWithImpl;
@override @useResult
$Res call({
 String id, int sequenceIndex, String title, String revisionCue, bool hasMedia
});




}
/// @nodoc
class __$FrameworkStepRefCopyWithImpl<$Res>
    implements _$FrameworkStepRefCopyWith<$Res> {
  __$FrameworkStepRefCopyWithImpl(this._self, this._then);

  final _FrameworkStepRef _self;
  final $Res Function(_FrameworkStepRef) _then;

/// Create a copy of FrameworkStepRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sequenceIndex = null,Object? title = null,Object? revisionCue = null,Object? hasMedia = null,}) {
  return _then(_FrameworkStepRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sequenceIndex: null == sequenceIndex ? _self.sequenceIndex : sequenceIndex // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,revisionCue: null == revisionCue ? _self.revisionCue : revisionCue // ignore: cast_nullable_to_non_nullable
as String,hasMedia: null == hasMedia ? _self.hasMedia : hasMedia // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$FrameworkSection {

 String get id; String get title; String get summary; int get rootSectionIndex; List<FrameworkStepRef> get steps; List<FrameworkSection> get subsections;
/// Create a copy of FrameworkSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrameworkSectionCopyWith<FrameworkSection> get copyWith => _$FrameworkSectionCopyWithImpl<FrameworkSection>(this as FrameworkSection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrameworkSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.rootSectionIndex, rootSectionIndex) || other.rootSectionIndex == rootSectionIndex)&&const DeepCollectionEquality().equals(other.steps, steps)&&const DeepCollectionEquality().equals(other.subsections, subsections));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,summary,rootSectionIndex,const DeepCollectionEquality().hash(steps),const DeepCollectionEquality().hash(subsections));

@override
String toString() {
  return 'FrameworkSection(id: $id, title: $title, summary: $summary, rootSectionIndex: $rootSectionIndex, steps: $steps, subsections: $subsections)';
}


}

/// @nodoc
abstract mixin class $FrameworkSectionCopyWith<$Res>  {
  factory $FrameworkSectionCopyWith(FrameworkSection value, $Res Function(FrameworkSection) _then) = _$FrameworkSectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, String summary, int rootSectionIndex, List<FrameworkStepRef> steps, List<FrameworkSection> subsections
});




}
/// @nodoc
class _$FrameworkSectionCopyWithImpl<$Res>
    implements $FrameworkSectionCopyWith<$Res> {
  _$FrameworkSectionCopyWithImpl(this._self, this._then);

  final FrameworkSection _self;
  final $Res Function(FrameworkSection) _then;

/// Create a copy of FrameworkSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? rootSectionIndex = null,Object? steps = null,Object? subsections = null,}) {
  return _then(FrameworkSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,rootSectionIndex: null == rootSectionIndex ? _self.rootSectionIndex : rootSectionIndex // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<FrameworkStepRef>,subsections: null == subsections ? _self.subsections : subsections // ignore: cast_nullable_to_non_nullable
as List<FrameworkSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [FrameworkSection].
extension FrameworkSectionPatterns on FrameworkSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FrameworkSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FrameworkSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrameworkSection value)  $default,){
final _that = this;
switch (_that) {
case _FrameworkSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrameworkSection value)?  $default,){
final _that = this;
switch (_that) {
case _FrameworkSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  int rootSectionIndex,  List<FrameworkStepRef> steps,  List<FrameworkSection> subsections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FrameworkSection() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.rootSectionIndex,_that.steps,_that.subsections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  int rootSectionIndex,  List<FrameworkStepRef> steps,  List<FrameworkSection> subsections)  $default,) {final _that = this;
switch (_that) {
case _FrameworkSection():
return $default(_that.id,_that.title,_that.summary,_that.rootSectionIndex,_that.steps,_that.subsections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String summary,  int rootSectionIndex,  List<FrameworkStepRef> steps,  List<FrameworkSection> subsections)?  $default,) {final _that = this;
switch (_that) {
case _FrameworkSection() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.rootSectionIndex,_that.steps,_that.subsections);case _:
  return null;

}
}

}

/// @nodoc


class _FrameworkSection extends FrameworkSection {
  const _FrameworkSection({required this.id, required this.title, required this.summary, required this.rootSectionIndex,  List<FrameworkStepRef> steps = const <FrameworkStepRef>[],  List<FrameworkSection> subsections = const <FrameworkSection>[]}): _steps = steps,_subsections = subsections,super._();
  

@override final  String id;
@override final  String title;
@override final  String summary;
@override final  int rootSectionIndex;
 final  List<FrameworkStepRef> _steps;
@override@JsonKey() List<FrameworkStepRef> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

 final  List<FrameworkSection> _subsections;
@override@JsonKey() List<FrameworkSection> get subsections {
  if (_subsections is EqualUnmodifiableListView) return _subsections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subsections);
}


/// Create a copy of FrameworkSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrameworkSectionCopyWith<_FrameworkSection> get copyWith => __$FrameworkSectionCopyWithImpl<_FrameworkSection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrameworkSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.rootSectionIndex, rootSectionIndex) || other.rootSectionIndex == rootSectionIndex)&&const DeepCollectionEquality().equals(other._steps, _steps)&&const DeepCollectionEquality().equals(other._subsections, _subsections));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,summary,rootSectionIndex,const DeepCollectionEquality().hash(_steps),const DeepCollectionEquality().hash(_subsections));

@override
String toString() {
  return 'FrameworkSection(id: $id, title: $title, summary: $summary, rootSectionIndex: $rootSectionIndex, steps: $steps, subsections: $subsections)';
}


}

/// @nodoc
abstract mixin class _$FrameworkSectionCopyWith<$Res> implements $FrameworkSectionCopyWith<$Res> {
  factory _$FrameworkSectionCopyWith(_FrameworkSection value, $Res Function(_FrameworkSection) _then) = __$FrameworkSectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String summary, int rootSectionIndex, List<FrameworkStepRef> steps, List<FrameworkSection> subsections
});




}
/// @nodoc
class __$FrameworkSectionCopyWithImpl<$Res>
    implements _$FrameworkSectionCopyWith<$Res> {
  __$FrameworkSectionCopyWithImpl(this._self, this._then);

  final _FrameworkSection _self;
  final $Res Function(_FrameworkSection) _then;

/// Create a copy of FrameworkSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? rootSectionIndex = null,Object? steps = null,Object? subsections = null,}) {
  return _then(_FrameworkSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,rootSectionIndex: null == rootSectionIndex ? _self.rootSectionIndex : rootSectionIndex // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<FrameworkStepRef>,subsections: null == subsections ? _self._subsections : subsections // ignore: cast_nullable_to_non_nullable
as List<FrameworkSection>,
  ));
}


}

/// @nodoc
mixin _$ExaminationFramework {

 String get examinationId; List<FrameworkSection> get sections;
/// Create a copy of ExaminationFramework
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationFrameworkCopyWith<ExaminationFramework> get copyWith => _$ExaminationFrameworkCopyWithImpl<ExaminationFramework>(this as ExaminationFramework, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationFramework&&(identical(other.examinationId, examinationId) || other.examinationId == examinationId)&&const DeepCollectionEquality().equals(other.sections, sections));
}


@override
int get hashCode => Object.hash(runtimeType,examinationId,const DeepCollectionEquality().hash(sections));

@override
String toString() {
  return 'ExaminationFramework(examinationId: $examinationId, sections: $sections)';
}


}

/// @nodoc
abstract mixin class $ExaminationFrameworkCopyWith<$Res>  {
  factory $ExaminationFrameworkCopyWith(ExaminationFramework value, $Res Function(ExaminationFramework) _then) = _$ExaminationFrameworkCopyWithImpl;
@useResult
$Res call({
 String examinationId, List<FrameworkSection> sections
});




}
/// @nodoc
class _$ExaminationFrameworkCopyWithImpl<$Res>
    implements $ExaminationFrameworkCopyWith<$Res> {
  _$ExaminationFrameworkCopyWithImpl(this._self, this._then);

  final ExaminationFramework _self;
  final $Res Function(ExaminationFramework) _then;

/// Create a copy of ExaminationFramework
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examinationId = null,Object? sections = null,}) {
  return _then(ExaminationFramework(
examinationId: null == examinationId ? _self.examinationId : examinationId // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<FrameworkSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationFramework].
extension ExaminationFrameworkPatterns on ExaminationFramework {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationFramework value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationFramework() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationFramework value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationFramework():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationFramework value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationFramework() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String examinationId,  List<FrameworkSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationFramework() when $default != null:
return $default(_that.examinationId,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String examinationId,  List<FrameworkSection> sections)  $default,) {final _that = this;
switch (_that) {
case _ExaminationFramework():
return $default(_that.examinationId,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String examinationId,  List<FrameworkSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationFramework() when $default != null:
return $default(_that.examinationId,_that.sections);case _:
  return null;

}
}

}

/// @nodoc


class _ExaminationFramework extends ExaminationFramework {
  const _ExaminationFramework({required this.examinationId, required  List<FrameworkSection> sections}): _sections = sections,super._();
  

@override final  String examinationId;
 final  List<FrameworkSection> _sections;
@override List<FrameworkSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of ExaminationFramework
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationFrameworkCopyWith<_ExaminationFramework> get copyWith => __$ExaminationFrameworkCopyWithImpl<_ExaminationFramework>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationFramework&&(identical(other.examinationId, examinationId) || other.examinationId == examinationId)&&const DeepCollectionEquality().equals(other._sections, _sections));
}


@override
int get hashCode => Object.hash(runtimeType,examinationId,const DeepCollectionEquality().hash(_sections));

@override
String toString() {
  return 'ExaminationFramework(examinationId: $examinationId, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$ExaminationFrameworkCopyWith<$Res> implements $ExaminationFrameworkCopyWith<$Res> {
  factory _$ExaminationFrameworkCopyWith(_ExaminationFramework value, $Res Function(_ExaminationFramework) _then) = __$ExaminationFrameworkCopyWithImpl;
@override @useResult
$Res call({
 String examinationId, List<FrameworkSection> sections
});




}
/// @nodoc
class __$ExaminationFrameworkCopyWithImpl<$Res>
    implements _$ExaminationFrameworkCopyWith<$Res> {
  __$ExaminationFrameworkCopyWithImpl(this._self, this._then);

  final _ExaminationFramework _self;
  final $Res Function(_ExaminationFramework) _then;

/// Create a copy of ExaminationFramework
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examinationId = null,Object? sections = null,}) {
  return _then(_ExaminationFramework(
examinationId: null == examinationId ? _self.examinationId : examinationId // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<FrameworkSection>,
  ));
}


}

// dart format on
