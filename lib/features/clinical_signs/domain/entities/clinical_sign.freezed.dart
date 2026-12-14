// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clinical_sign.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClinicalSignSummary {

 String get id; String get systemId; String get systemName; String get name; String get definition; ReviewStatus get reviewStatus;
/// Create a copy of ClinicalSignSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClinicalSignSummaryCopyWith<ClinicalSignSummary> get copyWith => _$ClinicalSignSummaryCopyWithImpl<ClinicalSignSummary>(this as ClinicalSignSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClinicalSignSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.name, name) || other.name == name)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,name,definition,reviewStatus);

@override
String toString() {
  return 'ClinicalSignSummary(id: $id, systemId: $systemId, systemName: $systemName, name: $name, definition: $definition, reviewStatus: $reviewStatus)';
}


}

/// @nodoc
abstract mixin class $ClinicalSignSummaryCopyWith<$Res>  {
  factory $ClinicalSignSummaryCopyWith(ClinicalSignSummary value, $Res Function(ClinicalSignSummary) _then) = _$ClinicalSignSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String systemId, String systemName, String name, String definition, ReviewStatus reviewStatus
});




}
/// @nodoc
class _$ClinicalSignSummaryCopyWithImpl<$Res>
    implements $ClinicalSignSummaryCopyWith<$Res> {
  _$ClinicalSignSummaryCopyWithImpl(this._self, this._then);

  final ClinicalSignSummary _self;
  final $Res Function(ClinicalSignSummary) _then;

/// Create a copy of ClinicalSignSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? name = null,Object? definition = null,Object? reviewStatus = null,}) {
  return _then(ClinicalSignSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ClinicalSignSummary].
extension ClinicalSignSummaryPatterns on ClinicalSignSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClinicalSignSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClinicalSignSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClinicalSignSummary value)  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClinicalSignSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String name,  String definition,  ReviewStatus reviewStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClinicalSignSummary() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.name,_that.definition,_that.reviewStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String name,  String definition,  ReviewStatus reviewStatus)  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignSummary():
return $default(_that.id,_that.systemId,_that.systemName,_that.name,_that.definition,_that.reviewStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String systemId,  String systemName,  String name,  String definition,  ReviewStatus reviewStatus)?  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignSummary() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.name,_that.definition,_that.reviewStatus);case _:
  return null;

}
}

}

/// @nodoc


class _ClinicalSignSummary implements ClinicalSignSummary {
  const _ClinicalSignSummary({required this.id, required this.systemId, required this.systemName, required this.name, required this.definition, required this.reviewStatus});
  

@override final  String id;
@override final  String systemId;
@override final  String systemName;
@override final  String name;
@override final  String definition;
@override final  ReviewStatus reviewStatus;

/// Create a copy of ClinicalSignSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClinicalSignSummaryCopyWith<_ClinicalSignSummary> get copyWith => __$ClinicalSignSummaryCopyWithImpl<_ClinicalSignSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClinicalSignSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.name, name) || other.name == name)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,name,definition,reviewStatus);

@override
String toString() {
  return 'ClinicalSignSummary(id: $id, systemId: $systemId, systemName: $systemName, name: $name, definition: $definition, reviewStatus: $reviewStatus)';
}


}

/// @nodoc
abstract mixin class _$ClinicalSignSummaryCopyWith<$Res> implements $ClinicalSignSummaryCopyWith<$Res> {
  factory _$ClinicalSignSummaryCopyWith(_ClinicalSignSummary value, $Res Function(_ClinicalSignSummary) _then) = __$ClinicalSignSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String systemId, String systemName, String name, String definition, ReviewStatus reviewStatus
});




}
/// @nodoc
class __$ClinicalSignSummaryCopyWithImpl<$Res>
    implements _$ClinicalSignSummaryCopyWith<$Res> {
  __$ClinicalSignSummaryCopyWithImpl(this._self, this._then);

  final _ClinicalSignSummary _self;
  final $Res Function(_ClinicalSignSummary) _then;

/// Create a copy of ClinicalSignSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? name = null,Object? definition = null,Object? reviewStatus = null,}) {
  return _then(_ClinicalSignSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,
  ));
}


}

/// @nodoc
mixin _$LinkedExaminationRef {

 String get id; String get title; String get systemName;
/// Create a copy of LinkedExaminationRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkedExaminationRefCopyWith<LinkedExaminationRef> get copyWith => _$LinkedExaminationRefCopyWithImpl<LinkedExaminationRef>(this as LinkedExaminationRef, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkedExaminationRef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.systemName, systemName) || other.systemName == systemName));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,systemName);

@override
String toString() {
  return 'LinkedExaminationRef(id: $id, title: $title, systemName: $systemName)';
}


}

/// @nodoc
abstract mixin class $LinkedExaminationRefCopyWith<$Res>  {
  factory $LinkedExaminationRefCopyWith(LinkedExaminationRef value, $Res Function(LinkedExaminationRef) _then) = _$LinkedExaminationRefCopyWithImpl;
@useResult
$Res call({
 String id, String title, String systemName
});




}
/// @nodoc
class _$LinkedExaminationRefCopyWithImpl<$Res>
    implements $LinkedExaminationRefCopyWith<$Res> {
  _$LinkedExaminationRefCopyWithImpl(this._self, this._then);

  final LinkedExaminationRef _self;
  final $Res Function(LinkedExaminationRef) _then;

/// Create a copy of LinkedExaminationRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? systemName = null,}) {
  return _then(LinkedExaminationRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LinkedExaminationRef].
extension LinkedExaminationRefPatterns on LinkedExaminationRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkedExaminationRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkedExaminationRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkedExaminationRef value)  $default,){
final _that = this;
switch (_that) {
case _LinkedExaminationRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkedExaminationRef value)?  $default,){
final _that = this;
switch (_that) {
case _LinkedExaminationRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String systemName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkedExaminationRef() when $default != null:
return $default(_that.id,_that.title,_that.systemName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String systemName)  $default,) {final _that = this;
switch (_that) {
case _LinkedExaminationRef():
return $default(_that.id,_that.title,_that.systemName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String systemName)?  $default,) {final _that = this;
switch (_that) {
case _LinkedExaminationRef() when $default != null:
return $default(_that.id,_that.title,_that.systemName);case _:
  return null;

}
}

}

/// @nodoc


class _LinkedExaminationRef implements LinkedExaminationRef {
  const _LinkedExaminationRef({required this.id, required this.title, required this.systemName});
  

@override final  String id;
@override final  String title;
@override final  String systemName;

/// Create a copy of LinkedExaminationRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkedExaminationRefCopyWith<_LinkedExaminationRef> get copyWith => __$LinkedExaminationRefCopyWithImpl<_LinkedExaminationRef>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkedExaminationRef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.systemName, systemName) || other.systemName == systemName));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,systemName);

@override
String toString() {
  return 'LinkedExaminationRef(id: $id, title: $title, systemName: $systemName)';
}


}

/// @nodoc
abstract mixin class _$LinkedExaminationRefCopyWith<$Res> implements $LinkedExaminationRefCopyWith<$Res> {
  factory _$LinkedExaminationRefCopyWith(_LinkedExaminationRef value, $Res Function(_LinkedExaminationRef) _then) = __$LinkedExaminationRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String systemName
});




}
/// @nodoc
class __$LinkedExaminationRefCopyWithImpl<$Res>
    implements _$LinkedExaminationRefCopyWith<$Res> {
  __$LinkedExaminationRefCopyWithImpl(this._self, this._then);

  final _LinkedExaminationRef _self;
  final $Res Function(_LinkedExaminationRef) _then;

/// Create a copy of LinkedExaminationRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? systemName = null,}) {
  return _then(_LinkedExaminationRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ClinicalSignDetail {

 String get id; String get systemId; String get systemName; String get name; String get definition; String get howToIdentify; String get examinationTechnique; String? get normalVsAbnormal; String get clinicalSignificance; List<String> get commonAssociations; List<LinkedExaminationRef> get linkedExaminations; List<MediaItem> get media; ReviewStatus get reviewStatus;
/// Create a copy of ClinicalSignDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClinicalSignDetailCopyWith<ClinicalSignDetail> get copyWith => _$ClinicalSignDetailCopyWithImpl<ClinicalSignDetail>(this as ClinicalSignDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClinicalSignDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.name, name) || other.name == name)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.howToIdentify, howToIdentify) || other.howToIdentify == howToIdentify)&&(identical(other.examinationTechnique, examinationTechnique) || other.examinationTechnique == examinationTechnique)&&(identical(other.normalVsAbnormal, normalVsAbnormal) || other.normalVsAbnormal == normalVsAbnormal)&&(identical(other.clinicalSignificance, clinicalSignificance) || other.clinicalSignificance == clinicalSignificance)&&const DeepCollectionEquality().equals(other.commonAssociations, commonAssociations)&&const DeepCollectionEquality().equals(other.linkedExaminations, linkedExaminations)&&const DeepCollectionEquality().equals(other.media, media)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,name,definition,howToIdentify,examinationTechnique,normalVsAbnormal,clinicalSignificance,const DeepCollectionEquality().hash(commonAssociations),const DeepCollectionEquality().hash(linkedExaminations),const DeepCollectionEquality().hash(media),reviewStatus);

@override
String toString() {
  return 'ClinicalSignDetail(id: $id, systemId: $systemId, systemName: $systemName, name: $name, definition: $definition, howToIdentify: $howToIdentify, examinationTechnique: $examinationTechnique, normalVsAbnormal: $normalVsAbnormal, clinicalSignificance: $clinicalSignificance, commonAssociations: $commonAssociations, linkedExaminations: $linkedExaminations, media: $media, reviewStatus: $reviewStatus)';
}


}

/// @nodoc
abstract mixin class $ClinicalSignDetailCopyWith<$Res>  {
  factory $ClinicalSignDetailCopyWith(ClinicalSignDetail value, $Res Function(ClinicalSignDetail) _then) = _$ClinicalSignDetailCopyWithImpl;
@useResult
$Res call({
 String id, String systemId, String systemName, String name, String definition, String howToIdentify, String examinationTechnique, String? normalVsAbnormal, String clinicalSignificance, List<String> commonAssociations, List<LinkedExaminationRef> linkedExaminations, List<MediaItem> media, ReviewStatus reviewStatus
});




}
/// @nodoc
class _$ClinicalSignDetailCopyWithImpl<$Res>
    implements $ClinicalSignDetailCopyWith<$Res> {
  _$ClinicalSignDetailCopyWithImpl(this._self, this._then);

  final ClinicalSignDetail _self;
  final $Res Function(ClinicalSignDetail) _then;

/// Create a copy of ClinicalSignDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? name = null,Object? definition = null,Object? howToIdentify = null,Object? examinationTechnique = null,Object? normalVsAbnormal = freezed,Object? clinicalSignificance = null,Object? commonAssociations = null,Object? linkedExaminations = null,Object? media = null,Object? reviewStatus = null,}) {
  return _then(ClinicalSignDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,howToIdentify: null == howToIdentify ? _self.howToIdentify : howToIdentify // ignore: cast_nullable_to_non_nullable
as String,examinationTechnique: null == examinationTechnique ? _self.examinationTechnique : examinationTechnique // ignore: cast_nullable_to_non_nullable
as String,normalVsAbnormal: freezed == normalVsAbnormal ? _self.normalVsAbnormal : normalVsAbnormal // ignore: cast_nullable_to_non_nullable
as String?,clinicalSignificance: null == clinicalSignificance ? _self.clinicalSignificance : clinicalSignificance // ignore: cast_nullable_to_non_nullable
as String,commonAssociations: null == commonAssociations ? _self.commonAssociations : commonAssociations // ignore: cast_nullable_to_non_nullable
as List<String>,linkedExaminations: null == linkedExaminations ? _self.linkedExaminations : linkedExaminations // ignore: cast_nullable_to_non_nullable
as List<LinkedExaminationRef>,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ClinicalSignDetail].
extension ClinicalSignDetailPatterns on ClinicalSignDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClinicalSignDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClinicalSignDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClinicalSignDetail value)  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClinicalSignDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String name,  String definition,  String howToIdentify,  String examinationTechnique,  String? normalVsAbnormal,  String clinicalSignificance,  List<String> commonAssociations,  List<LinkedExaminationRef> linkedExaminations,  List<MediaItem> media,  ReviewStatus reviewStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClinicalSignDetail() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.name,_that.definition,_that.howToIdentify,_that.examinationTechnique,_that.normalVsAbnormal,_that.clinicalSignificance,_that.commonAssociations,_that.linkedExaminations,_that.media,_that.reviewStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String systemId,  String systemName,  String name,  String definition,  String howToIdentify,  String examinationTechnique,  String? normalVsAbnormal,  String clinicalSignificance,  List<String> commonAssociations,  List<LinkedExaminationRef> linkedExaminations,  List<MediaItem> media,  ReviewStatus reviewStatus)  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignDetail():
return $default(_that.id,_that.systemId,_that.systemName,_that.name,_that.definition,_that.howToIdentify,_that.examinationTechnique,_that.normalVsAbnormal,_that.clinicalSignificance,_that.commonAssociations,_that.linkedExaminations,_that.media,_that.reviewStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String systemId,  String systemName,  String name,  String definition,  String howToIdentify,  String examinationTechnique,  String? normalVsAbnormal,  String clinicalSignificance,  List<String> commonAssociations,  List<LinkedExaminationRef> linkedExaminations,  List<MediaItem> media,  ReviewStatus reviewStatus)?  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignDetail() when $default != null:
return $default(_that.id,_that.systemId,_that.systemName,_that.name,_that.definition,_that.howToIdentify,_that.examinationTechnique,_that.normalVsAbnormal,_that.clinicalSignificance,_that.commonAssociations,_that.linkedExaminations,_that.media,_that.reviewStatus);case _:
  return null;

}
}

}

/// @nodoc


class _ClinicalSignDetail implements ClinicalSignDetail {
  const _ClinicalSignDetail({required this.id, required this.systemId, required this.systemName, required this.name, required this.definition, required this.howToIdentify, required this.examinationTechnique, this.normalVsAbnormal, required this.clinicalSignificance, required  List<String> commonAssociations, required  List<LinkedExaminationRef> linkedExaminations, required  List<MediaItem> media, required this.reviewStatus}): _commonAssociations = commonAssociations,_linkedExaminations = linkedExaminations,_media = media;
  

@override final  String id;
@override final  String systemId;
@override final  String systemName;
@override final  String name;
@override final  String definition;
@override final  String howToIdentify;
@override final  String examinationTechnique;
@override final  String? normalVsAbnormal;
@override final  String clinicalSignificance;
 final  List<String> _commonAssociations;
@override List<String> get commonAssociations {
  if (_commonAssociations is EqualUnmodifiableListView) return _commonAssociations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonAssociations);
}

 final  List<LinkedExaminationRef> _linkedExaminations;
@override List<LinkedExaminationRef> get linkedExaminations {
  if (_linkedExaminations is EqualUnmodifiableListView) return _linkedExaminations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_linkedExaminations);
}

 final  List<MediaItem> _media;
@override List<MediaItem> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override final  ReviewStatus reviewStatus;

/// Create a copy of ClinicalSignDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClinicalSignDetailCopyWith<_ClinicalSignDetail> get copyWith => __$ClinicalSignDetailCopyWithImpl<_ClinicalSignDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClinicalSignDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.systemName, systemName) || other.systemName == systemName)&&(identical(other.name, name) || other.name == name)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.howToIdentify, howToIdentify) || other.howToIdentify == howToIdentify)&&(identical(other.examinationTechnique, examinationTechnique) || other.examinationTechnique == examinationTechnique)&&(identical(other.normalVsAbnormal, normalVsAbnormal) || other.normalVsAbnormal == normalVsAbnormal)&&(identical(other.clinicalSignificance, clinicalSignificance) || other.clinicalSignificance == clinicalSignificance)&&const DeepCollectionEquality().equals(other._commonAssociations, _commonAssociations)&&const DeepCollectionEquality().equals(other._linkedExaminations, _linkedExaminations)&&const DeepCollectionEquality().equals(other._media, _media)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus));
}


@override
int get hashCode => Object.hash(runtimeType,id,systemId,systemName,name,definition,howToIdentify,examinationTechnique,normalVsAbnormal,clinicalSignificance,const DeepCollectionEquality().hash(_commonAssociations),const DeepCollectionEquality().hash(_linkedExaminations),const DeepCollectionEquality().hash(_media),reviewStatus);

@override
String toString() {
  return 'ClinicalSignDetail(id: $id, systemId: $systemId, systemName: $systemName, name: $name, definition: $definition, howToIdentify: $howToIdentify, examinationTechnique: $examinationTechnique, normalVsAbnormal: $normalVsAbnormal, clinicalSignificance: $clinicalSignificance, commonAssociations: $commonAssociations, linkedExaminations: $linkedExaminations, media: $media, reviewStatus: $reviewStatus)';
}


}

/// @nodoc
abstract mixin class _$ClinicalSignDetailCopyWith<$Res> implements $ClinicalSignDetailCopyWith<$Res> {
  factory _$ClinicalSignDetailCopyWith(_ClinicalSignDetail value, $Res Function(_ClinicalSignDetail) _then) = __$ClinicalSignDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String systemId, String systemName, String name, String definition, String howToIdentify, String examinationTechnique, String? normalVsAbnormal, String clinicalSignificance, List<String> commonAssociations, List<LinkedExaminationRef> linkedExaminations, List<MediaItem> media, ReviewStatus reviewStatus
});




}
/// @nodoc
class __$ClinicalSignDetailCopyWithImpl<$Res>
    implements _$ClinicalSignDetailCopyWith<$Res> {
  __$ClinicalSignDetailCopyWithImpl(this._self, this._then);

  final _ClinicalSignDetail _self;
  final $Res Function(_ClinicalSignDetail) _then;

/// Create a copy of ClinicalSignDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? systemId = null,Object? systemName = null,Object? name = null,Object? definition = null,Object? howToIdentify = null,Object? examinationTechnique = null,Object? normalVsAbnormal = freezed,Object? clinicalSignificance = null,Object? commonAssociations = null,Object? linkedExaminations = null,Object? media = null,Object? reviewStatus = null,}) {
  return _then(_ClinicalSignDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,systemName: null == systemName ? _self.systemName : systemName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,howToIdentify: null == howToIdentify ? _self.howToIdentify : howToIdentify // ignore: cast_nullable_to_non_nullable
as String,examinationTechnique: null == examinationTechnique ? _self.examinationTechnique : examinationTechnique // ignore: cast_nullable_to_non_nullable
as String,normalVsAbnormal: freezed == normalVsAbnormal ? _self.normalVsAbnormal : normalVsAbnormal // ignore: cast_nullable_to_non_nullable
as String?,clinicalSignificance: null == clinicalSignificance ? _self.clinicalSignificance : clinicalSignificance // ignore: cast_nullable_to_non_nullable
as String,commonAssociations: null == commonAssociations ? _self._commonAssociations : commonAssociations // ignore: cast_nullable_to_non_nullable
as List<String>,linkedExaminations: null == linkedExaminations ? _self._linkedExaminations : linkedExaminations // ignore: cast_nullable_to_non_nullable
as List<LinkedExaminationRef>,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,
  ));
}


}

// dart format on
