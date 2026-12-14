// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_bundle_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentBundleDto {

 String get id; int get version; DateTime? get updatedAt; List<ClinicalSystemDto> get systems; List<ExaminationDto> get examinations; List<ClinicalSignDto> get clinicalSigns;
/// Create a copy of ContentBundleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentBundleDtoCopyWith<ContentBundleDto> get copyWith => _$ContentBundleDtoCopyWithImpl<ContentBundleDto>(this as ContentBundleDto, _$identity);

  /// Serializes this ContentBundleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentBundleDto&&(identical(other.id, id) || other.id == id)&&(identical(other.version, version) || other.version == version)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.systems, systems)&&const DeepCollectionEquality().equals(other.examinations, examinations)&&const DeepCollectionEquality().equals(other.clinicalSigns, clinicalSigns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,version,updatedAt,const DeepCollectionEquality().hash(systems),const DeepCollectionEquality().hash(examinations),const DeepCollectionEquality().hash(clinicalSigns));

@override
String toString() {
  return 'ContentBundleDto(id: $id, version: $version, updatedAt: $updatedAt, systems: $systems, examinations: $examinations, clinicalSigns: $clinicalSigns)';
}


}

/// @nodoc
abstract mixin class $ContentBundleDtoCopyWith<$Res>  {
  factory $ContentBundleDtoCopyWith(ContentBundleDto value, $Res Function(ContentBundleDto) _then) = _$ContentBundleDtoCopyWithImpl;
@useResult
$Res call({
 String id, int version, DateTime? updatedAt, List<ClinicalSystemDto> systems, List<ExaminationDto> examinations, List<ClinicalSignDto> clinicalSigns
});




}
/// @nodoc
class _$ContentBundleDtoCopyWithImpl<$Res>
    implements $ContentBundleDtoCopyWith<$Res> {
  _$ContentBundleDtoCopyWithImpl(this._self, this._then);

  final ContentBundleDto _self;
  final $Res Function(ContentBundleDto) _then;

/// Create a copy of ContentBundleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? version = null,Object? updatedAt = freezed,Object? systems = null,Object? examinations = null,Object? clinicalSigns = null,}) {
  return _then(ContentBundleDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,systems: null == systems ? _self.systems : systems // ignore: cast_nullable_to_non_nullable
as List<ClinicalSystemDto>,examinations: null == examinations ? _self.examinations : examinations // ignore: cast_nullable_to_non_nullable
as List<ExaminationDto>,clinicalSigns: null == clinicalSigns ? _self.clinicalSigns : clinicalSigns // ignore: cast_nullable_to_non_nullable
as List<ClinicalSignDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentBundleDto].
extension ContentBundleDtoPatterns on ContentBundleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentBundleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentBundleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentBundleDto value)  $default,){
final _that = this;
switch (_that) {
case _ContentBundleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentBundleDto value)?  $default,){
final _that = this;
switch (_that) {
case _ContentBundleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int version,  DateTime? updatedAt,  List<ClinicalSystemDto> systems,  List<ExaminationDto> examinations,  List<ClinicalSignDto> clinicalSigns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentBundleDto() when $default != null:
return $default(_that.id,_that.version,_that.updatedAt,_that.systems,_that.examinations,_that.clinicalSigns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int version,  DateTime? updatedAt,  List<ClinicalSystemDto> systems,  List<ExaminationDto> examinations,  List<ClinicalSignDto> clinicalSigns)  $default,) {final _that = this;
switch (_that) {
case _ContentBundleDto():
return $default(_that.id,_that.version,_that.updatedAt,_that.systems,_that.examinations,_that.clinicalSigns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int version,  DateTime? updatedAt,  List<ClinicalSystemDto> systems,  List<ExaminationDto> examinations,  List<ClinicalSignDto> clinicalSigns)?  $default,) {final _that = this;
switch (_that) {
case _ContentBundleDto() when $default != null:
return $default(_that.id,_that.version,_that.updatedAt,_that.systems,_that.examinations,_that.clinicalSigns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentBundleDto implements ContentBundleDto {
  const _ContentBundleDto({required this.id, required this.version, this.updatedAt,  List<ClinicalSystemDto> systems = const <ClinicalSystemDto>[],  List<ExaminationDto> examinations = const <ExaminationDto>[],  List<ClinicalSignDto> clinicalSigns = const <ClinicalSignDto>[]}): _systems = systems,_examinations = examinations,_clinicalSigns = clinicalSigns;
  factory _ContentBundleDto.fromJson(Map<String, dynamic> json) => _$ContentBundleDtoFromJson(json);

@override final  String id;
@override final  int version;
@override final  DateTime? updatedAt;
 final  List<ClinicalSystemDto> _systems;
@override@JsonKey() List<ClinicalSystemDto> get systems {
  if (_systems is EqualUnmodifiableListView) return _systems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_systems);
}

 final  List<ExaminationDto> _examinations;
@override@JsonKey() List<ExaminationDto> get examinations {
  if (_examinations is EqualUnmodifiableListView) return _examinations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_examinations);
}

 final  List<ClinicalSignDto> _clinicalSigns;
@override@JsonKey() List<ClinicalSignDto> get clinicalSigns {
  if (_clinicalSigns is EqualUnmodifiableListView) return _clinicalSigns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clinicalSigns);
}


/// Create a copy of ContentBundleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentBundleDtoCopyWith<_ContentBundleDto> get copyWith => __$ContentBundleDtoCopyWithImpl<_ContentBundleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentBundleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentBundleDto&&(identical(other.id, id) || other.id == id)&&(identical(other.version, version) || other.version == version)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._systems, _systems)&&const DeepCollectionEquality().equals(other._examinations, _examinations)&&const DeepCollectionEquality().equals(other._clinicalSigns, _clinicalSigns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,version,updatedAt,const DeepCollectionEquality().hash(_systems),const DeepCollectionEquality().hash(_examinations),const DeepCollectionEquality().hash(_clinicalSigns));

@override
String toString() {
  return 'ContentBundleDto(id: $id, version: $version, updatedAt: $updatedAt, systems: $systems, examinations: $examinations, clinicalSigns: $clinicalSigns)';
}


}

/// @nodoc
abstract mixin class _$ContentBundleDtoCopyWith<$Res> implements $ContentBundleDtoCopyWith<$Res> {
  factory _$ContentBundleDtoCopyWith(_ContentBundleDto value, $Res Function(_ContentBundleDto) _then) = __$ContentBundleDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int version, DateTime? updatedAt, List<ClinicalSystemDto> systems, List<ExaminationDto> examinations, List<ClinicalSignDto> clinicalSigns
});




}
/// @nodoc
class __$ContentBundleDtoCopyWithImpl<$Res>
    implements _$ContentBundleDtoCopyWith<$Res> {
  __$ContentBundleDtoCopyWithImpl(this._self, this._then);

  final _ContentBundleDto _self;
  final $Res Function(_ContentBundleDto) _then;

/// Create a copy of ContentBundleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? version = null,Object? updatedAt = freezed,Object? systems = null,Object? examinations = null,Object? clinicalSigns = null,}) {
  return _then(_ContentBundleDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,systems: null == systems ? _self._systems : systems // ignore: cast_nullable_to_non_nullable
as List<ClinicalSystemDto>,examinations: null == examinations ? _self._examinations : examinations // ignore: cast_nullable_to_non_nullable
as List<ExaminationDto>,clinicalSigns: null == clinicalSigns ? _self._clinicalSigns : clinicalSigns // ignore: cast_nullable_to_non_nullable
as List<ClinicalSignDto>,
  ));
}


}


/// @nodoc
mixin _$ClinicalSystemDto {

 String get id; String get name; String get summary; String get iconKey; int get sortOrder;
/// Create a copy of ClinicalSystemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClinicalSystemDtoCopyWith<ClinicalSystemDto> get copyWith => _$ClinicalSystemDtoCopyWithImpl<ClinicalSystemDto>(this as ClinicalSystemDto, _$identity);

  /// Serializes this ClinicalSystemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClinicalSystemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,summary,iconKey,sortOrder);

@override
String toString() {
  return 'ClinicalSystemDto(id: $id, name: $name, summary: $summary, iconKey: $iconKey, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $ClinicalSystemDtoCopyWith<$Res>  {
  factory $ClinicalSystemDtoCopyWith(ClinicalSystemDto value, $Res Function(ClinicalSystemDto) _then) = _$ClinicalSystemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String summary, String iconKey, int sortOrder
});




}
/// @nodoc
class _$ClinicalSystemDtoCopyWithImpl<$Res>
    implements $ClinicalSystemDtoCopyWith<$Res> {
  _$ClinicalSystemDtoCopyWithImpl(this._self, this._then);

  final ClinicalSystemDto _self;
  final $Res Function(ClinicalSystemDto) _then;

/// Create a copy of ClinicalSystemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? summary = null,Object? iconKey = null,Object? sortOrder = null,}) {
  return _then(ClinicalSystemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ClinicalSystemDto].
extension ClinicalSystemDtoPatterns on ClinicalSystemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClinicalSystemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClinicalSystemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClinicalSystemDto value)  $default,){
final _that = this;
switch (_that) {
case _ClinicalSystemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClinicalSystemDto value)?  $default,){
final _that = this;
switch (_that) {
case _ClinicalSystemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String summary,  String iconKey,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClinicalSystemDto() when $default != null:
return $default(_that.id,_that.name,_that.summary,_that.iconKey,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String summary,  String iconKey,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _ClinicalSystemDto():
return $default(_that.id,_that.name,_that.summary,_that.iconKey,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String summary,  String iconKey,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _ClinicalSystemDto() when $default != null:
return $default(_that.id,_that.name,_that.summary,_that.iconKey,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClinicalSystemDto implements ClinicalSystemDto {
  const _ClinicalSystemDto({required this.id, required this.name, required this.summary, required this.iconKey, required this.sortOrder});
  factory _ClinicalSystemDto.fromJson(Map<String, dynamic> json) => _$ClinicalSystemDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String summary;
@override final  String iconKey;
@override final  int sortOrder;

/// Create a copy of ClinicalSystemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClinicalSystemDtoCopyWith<_ClinicalSystemDto> get copyWith => __$ClinicalSystemDtoCopyWithImpl<_ClinicalSystemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClinicalSystemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClinicalSystemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,summary,iconKey,sortOrder);

@override
String toString() {
  return 'ClinicalSystemDto(id: $id, name: $name, summary: $summary, iconKey: $iconKey, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$ClinicalSystemDtoCopyWith<$Res> implements $ClinicalSystemDtoCopyWith<$Res> {
  factory _$ClinicalSystemDtoCopyWith(_ClinicalSystemDto value, $Res Function(_ClinicalSystemDto) _then) = __$ClinicalSystemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String summary, String iconKey, int sortOrder
});




}
/// @nodoc
class __$ClinicalSystemDtoCopyWithImpl<$Res>
    implements _$ClinicalSystemDtoCopyWith<$Res> {
  __$ClinicalSystemDtoCopyWithImpl(this._self, this._then);

  final _ClinicalSystemDto _self;
  final $Res Function(_ClinicalSystemDto) _then;

/// Create a copy of ClinicalSystemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? summary = null,Object? iconKey = null,Object? sortOrder = null,}) {
  return _then(_ClinicalSystemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExaminationDto {

 String get id; String get systemId; String get title; String get description; String get clinicalPurpose; int get estimatedMinutes; Difficulty get difficulty; bool get isFocused; int get sortOrder; ReviewStatus get reviewStatus; List<String> get equipment; List<LearningObjectiveDto> get objectives; List<ExaminationSectionDto> get sections; List<InterpretationFindingDto> get interpretation; List<String> get completionSteps;
/// Create a copy of ExaminationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationDtoCopyWith<ExaminationDto> get copyWith => _$ExaminationDtoCopyWithImpl<ExaminationDto>(this as ExaminationDto, _$identity);

  /// Serializes this ExaminationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.clinicalPurpose, clinicalPurpose) || other.clinicalPurpose == clinicalPurpose)&&(identical(other.estimatedMinutes, estimatedMinutes) || other.estimatedMinutes == estimatedMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.isFocused, isFocused) || other.isFocused == isFocused)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&const DeepCollectionEquality().equals(other.equipment, equipment)&&const DeepCollectionEquality().equals(other.objectives, objectives)&&const DeepCollectionEquality().equals(other.sections, sections)&&const DeepCollectionEquality().equals(other.interpretation, interpretation)&&const DeepCollectionEquality().equals(other.completionSteps, completionSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,systemId,title,description,clinicalPurpose,estimatedMinutes,difficulty,isFocused,sortOrder,reviewStatus,const DeepCollectionEquality().hash(equipment),const DeepCollectionEquality().hash(objectives),const DeepCollectionEquality().hash(sections),const DeepCollectionEquality().hash(interpretation),const DeepCollectionEquality().hash(completionSteps));

@override
String toString() {
  return 'ExaminationDto(id: $id, systemId: $systemId, title: $title, description: $description, clinicalPurpose: $clinicalPurpose, estimatedMinutes: $estimatedMinutes, difficulty: $difficulty, isFocused: $isFocused, sortOrder: $sortOrder, reviewStatus: $reviewStatus, equipment: $equipment, objectives: $objectives, sections: $sections, interpretation: $interpretation, completionSteps: $completionSteps)';
}


}

/// @nodoc
abstract mixin class $ExaminationDtoCopyWith<$Res>  {
  factory $ExaminationDtoCopyWith(ExaminationDto value, $Res Function(ExaminationDto) _then) = _$ExaminationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String systemId, String title, String description, String clinicalPurpose, int estimatedMinutes, Difficulty difficulty, bool isFocused, int sortOrder, ReviewStatus reviewStatus, List<String> equipment, List<LearningObjectiveDto> objectives, List<ExaminationSectionDto> sections, List<InterpretationFindingDto> interpretation, List<String> completionSteps
});




}
/// @nodoc
class _$ExaminationDtoCopyWithImpl<$Res>
    implements $ExaminationDtoCopyWith<$Res> {
  _$ExaminationDtoCopyWithImpl(this._self, this._then);

  final ExaminationDto _self;
  final $Res Function(ExaminationDto) _then;

/// Create a copy of ExaminationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? systemId = null,Object? title = null,Object? description = null,Object? clinicalPurpose = null,Object? estimatedMinutes = null,Object? difficulty = null,Object? isFocused = null,Object? sortOrder = null,Object? reviewStatus = null,Object? equipment = null,Object? objectives = null,Object? sections = null,Object? interpretation = null,Object? completionSteps = null,}) {
  return _then(ExaminationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,clinicalPurpose: null == clinicalPurpose ? _self.clinicalPurpose : clinicalPurpose // ignore: cast_nullable_to_non_nullable
as String,estimatedMinutes: null == estimatedMinutes ? _self.estimatedMinutes : estimatedMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,isFocused: null == isFocused ? _self.isFocused : isFocused // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,equipment: null == equipment ? _self.equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>,objectives: null == objectives ? _self.objectives : objectives // ignore: cast_nullable_to_non_nullable
as List<LearningObjectiveDto>,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<ExaminationSectionDto>,interpretation: null == interpretation ? _self.interpretation : interpretation // ignore: cast_nullable_to_non_nullable
as List<InterpretationFindingDto>,completionSteps: null == completionSteps ? _self.completionSteps : completionSteps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationDto].
extension ExaminationDtoPatterns on ExaminationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationDto value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String systemId,  String title,  String description,  String clinicalPurpose,  int estimatedMinutes,  Difficulty difficulty,  bool isFocused,  int sortOrder,  ReviewStatus reviewStatus,  List<String> equipment,  List<LearningObjectiveDto> objectives,  List<ExaminationSectionDto> sections,  List<InterpretationFindingDto> interpretation,  List<String> completionSteps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationDto() when $default != null:
return $default(_that.id,_that.systemId,_that.title,_that.description,_that.clinicalPurpose,_that.estimatedMinutes,_that.difficulty,_that.isFocused,_that.sortOrder,_that.reviewStatus,_that.equipment,_that.objectives,_that.sections,_that.interpretation,_that.completionSteps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String systemId,  String title,  String description,  String clinicalPurpose,  int estimatedMinutes,  Difficulty difficulty,  bool isFocused,  int sortOrder,  ReviewStatus reviewStatus,  List<String> equipment,  List<LearningObjectiveDto> objectives,  List<ExaminationSectionDto> sections,  List<InterpretationFindingDto> interpretation,  List<String> completionSteps)  $default,) {final _that = this;
switch (_that) {
case _ExaminationDto():
return $default(_that.id,_that.systemId,_that.title,_that.description,_that.clinicalPurpose,_that.estimatedMinutes,_that.difficulty,_that.isFocused,_that.sortOrder,_that.reviewStatus,_that.equipment,_that.objectives,_that.sections,_that.interpretation,_that.completionSteps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String systemId,  String title,  String description,  String clinicalPurpose,  int estimatedMinutes,  Difficulty difficulty,  bool isFocused,  int sortOrder,  ReviewStatus reviewStatus,  List<String> equipment,  List<LearningObjectiveDto> objectives,  List<ExaminationSectionDto> sections,  List<InterpretationFindingDto> interpretation,  List<String> completionSteps)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationDto() when $default != null:
return $default(_that.id,_that.systemId,_that.title,_that.description,_that.clinicalPurpose,_that.estimatedMinutes,_that.difficulty,_that.isFocused,_that.sortOrder,_that.reviewStatus,_that.equipment,_that.objectives,_that.sections,_that.interpretation,_that.completionSteps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExaminationDto implements ExaminationDto {
  const _ExaminationDto({required this.id, required this.systemId, required this.title, required this.description, required this.clinicalPurpose, required this.estimatedMinutes, required this.difficulty, this.isFocused = false, required this.sortOrder, this.reviewStatus = ReviewStatus.pendingClinicalReview,  List<String> equipment = const <String>[],  List<LearningObjectiveDto> objectives = const <LearningObjectiveDto>[],  List<ExaminationSectionDto> sections = const <ExaminationSectionDto>[],  List<InterpretationFindingDto> interpretation = const <InterpretationFindingDto>[],  List<String> completionSteps = const <String>[]}): _equipment = equipment,_objectives = objectives,_sections = sections,_interpretation = interpretation,_completionSteps = completionSteps;
  factory _ExaminationDto.fromJson(Map<String, dynamic> json) => _$ExaminationDtoFromJson(json);

@override final  String id;
@override final  String systemId;
@override final  String title;
@override final  String description;
@override final  String clinicalPurpose;
@override final  int estimatedMinutes;
@override final  Difficulty difficulty;
@override@JsonKey() final  bool isFocused;
@override final  int sortOrder;
@override@JsonKey() final  ReviewStatus reviewStatus;
 final  List<String> _equipment;
@override@JsonKey() List<String> get equipment {
  if (_equipment is EqualUnmodifiableListView) return _equipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipment);
}

 final  List<LearningObjectiveDto> _objectives;
@override@JsonKey() List<LearningObjectiveDto> get objectives {
  if (_objectives is EqualUnmodifiableListView) return _objectives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_objectives);
}

 final  List<ExaminationSectionDto> _sections;
@override@JsonKey() List<ExaminationSectionDto> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

 final  List<InterpretationFindingDto> _interpretation;
@override@JsonKey() List<InterpretationFindingDto> get interpretation {
  if (_interpretation is EqualUnmodifiableListView) return _interpretation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interpretation);
}

 final  List<String> _completionSteps;
@override@JsonKey() List<String> get completionSteps {
  if (_completionSteps is EqualUnmodifiableListView) return _completionSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completionSteps);
}


/// Create a copy of ExaminationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationDtoCopyWith<_ExaminationDto> get copyWith => __$ExaminationDtoCopyWithImpl<_ExaminationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExaminationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.clinicalPurpose, clinicalPurpose) || other.clinicalPurpose == clinicalPurpose)&&(identical(other.estimatedMinutes, estimatedMinutes) || other.estimatedMinutes == estimatedMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.isFocused, isFocused) || other.isFocused == isFocused)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&const DeepCollectionEquality().equals(other._equipment, _equipment)&&const DeepCollectionEquality().equals(other._objectives, _objectives)&&const DeepCollectionEquality().equals(other._sections, _sections)&&const DeepCollectionEquality().equals(other._interpretation, _interpretation)&&const DeepCollectionEquality().equals(other._completionSteps, _completionSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,systemId,title,description,clinicalPurpose,estimatedMinutes,difficulty,isFocused,sortOrder,reviewStatus,const DeepCollectionEquality().hash(_equipment),const DeepCollectionEquality().hash(_objectives),const DeepCollectionEquality().hash(_sections),const DeepCollectionEquality().hash(_interpretation),const DeepCollectionEquality().hash(_completionSteps));

@override
String toString() {
  return 'ExaminationDto(id: $id, systemId: $systemId, title: $title, description: $description, clinicalPurpose: $clinicalPurpose, estimatedMinutes: $estimatedMinutes, difficulty: $difficulty, isFocused: $isFocused, sortOrder: $sortOrder, reviewStatus: $reviewStatus, equipment: $equipment, objectives: $objectives, sections: $sections, interpretation: $interpretation, completionSteps: $completionSteps)';
}


}

/// @nodoc
abstract mixin class _$ExaminationDtoCopyWith<$Res> implements $ExaminationDtoCopyWith<$Res> {
  factory _$ExaminationDtoCopyWith(_ExaminationDto value, $Res Function(_ExaminationDto) _then) = __$ExaminationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String systemId, String title, String description, String clinicalPurpose, int estimatedMinutes, Difficulty difficulty, bool isFocused, int sortOrder, ReviewStatus reviewStatus, List<String> equipment, List<LearningObjectiveDto> objectives, List<ExaminationSectionDto> sections, List<InterpretationFindingDto> interpretation, List<String> completionSteps
});




}
/// @nodoc
class __$ExaminationDtoCopyWithImpl<$Res>
    implements _$ExaminationDtoCopyWith<$Res> {
  __$ExaminationDtoCopyWithImpl(this._self, this._then);

  final _ExaminationDto _self;
  final $Res Function(_ExaminationDto) _then;

/// Create a copy of ExaminationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? systemId = null,Object? title = null,Object? description = null,Object? clinicalPurpose = null,Object? estimatedMinutes = null,Object? difficulty = null,Object? isFocused = null,Object? sortOrder = null,Object? reviewStatus = null,Object? equipment = null,Object? objectives = null,Object? sections = null,Object? interpretation = null,Object? completionSteps = null,}) {
  return _then(_ExaminationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,clinicalPurpose: null == clinicalPurpose ? _self.clinicalPurpose : clinicalPurpose // ignore: cast_nullable_to_non_nullable
as String,estimatedMinutes: null == estimatedMinutes ? _self.estimatedMinutes : estimatedMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,isFocused: null == isFocused ? _self.isFocused : isFocused // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,equipment: null == equipment ? _self._equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>,objectives: null == objectives ? _self._objectives : objectives // ignore: cast_nullable_to_non_nullable
as List<LearningObjectiveDto>,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<ExaminationSectionDto>,interpretation: null == interpretation ? _self._interpretation : interpretation // ignore: cast_nullable_to_non_nullable
as List<InterpretationFindingDto>,completionSteps: null == completionSteps ? _self._completionSteps : completionSteps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$LearningObjectiveDto {

 String get id; String get text;
/// Create a copy of LearningObjectiveDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearningObjectiveDtoCopyWith<LearningObjectiveDto> get copyWith => _$LearningObjectiveDtoCopyWithImpl<LearningObjectiveDto>(this as LearningObjectiveDto, _$identity);

  /// Serializes this LearningObjectiveDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearningObjectiveDto&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,text);

@override
String toString() {
  return 'LearningObjectiveDto(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class $LearningObjectiveDtoCopyWith<$Res>  {
  factory $LearningObjectiveDtoCopyWith(LearningObjectiveDto value, $Res Function(LearningObjectiveDto) _then) = _$LearningObjectiveDtoCopyWithImpl;
@useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class _$LearningObjectiveDtoCopyWithImpl<$Res>
    implements $LearningObjectiveDtoCopyWith<$Res> {
  _$LearningObjectiveDtoCopyWithImpl(this._self, this._then);

  final LearningObjectiveDto _self;
  final $Res Function(LearningObjectiveDto) _then;

/// Create a copy of LearningObjectiveDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,}) {
  return _then(LearningObjectiveDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LearningObjectiveDto].
extension LearningObjectiveDtoPatterns on LearningObjectiveDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearningObjectiveDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearningObjectiveDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearningObjectiveDto value)  $default,){
final _that = this;
switch (_that) {
case _LearningObjectiveDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearningObjectiveDto value)?  $default,){
final _that = this;
switch (_that) {
case _LearningObjectiveDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearningObjectiveDto() when $default != null:
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text)  $default,) {final _that = this;
switch (_that) {
case _LearningObjectiveDto():
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text)?  $default,) {final _that = this;
switch (_that) {
case _LearningObjectiveDto() when $default != null:
return $default(_that.id,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LearningObjectiveDto implements LearningObjectiveDto {
  const _LearningObjectiveDto({required this.id, required this.text});
  factory _LearningObjectiveDto.fromJson(Map<String, dynamic> json) => _$LearningObjectiveDtoFromJson(json);

@override final  String id;
@override final  String text;

/// Create a copy of LearningObjectiveDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearningObjectiveDtoCopyWith<_LearningObjectiveDto> get copyWith => __$LearningObjectiveDtoCopyWithImpl<_LearningObjectiveDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearningObjectiveDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearningObjectiveDto&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,text);

@override
String toString() {
  return 'LearningObjectiveDto(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class _$LearningObjectiveDtoCopyWith<$Res> implements $LearningObjectiveDtoCopyWith<$Res> {
  factory _$LearningObjectiveDtoCopyWith(_LearningObjectiveDto value, $Res Function(_LearningObjectiveDto) _then) = __$LearningObjectiveDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class __$LearningObjectiveDtoCopyWithImpl<$Res>
    implements _$LearningObjectiveDtoCopyWith<$Res> {
  __$LearningObjectiveDtoCopyWithImpl(this._self, this._then);

  final _LearningObjectiveDto _self;
  final $Res Function(_LearningObjectiveDto) _then;

/// Create a copy of LearningObjectiveDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,}) {
  return _then(_LearningObjectiveDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExaminationSectionDto {

 String get id; String get title; String get summary; String? get patientPositioning; String? get examinerPositioning; List<ExaminationSectionDto> get subsections; List<ExaminationStepDto> get steps;
/// Create a copy of ExaminationSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationSectionDtoCopyWith<ExaminationSectionDto> get copyWith => _$ExaminationSectionDtoCopyWithImpl<ExaminationSectionDto>(this as ExaminationSectionDto, _$identity);

  /// Serializes this ExaminationSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationSectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.patientPositioning, patientPositioning) || other.patientPositioning == patientPositioning)&&(identical(other.examinerPositioning, examinerPositioning) || other.examinerPositioning == examinerPositioning)&&const DeepCollectionEquality().equals(other.subsections, subsections)&&const DeepCollectionEquality().equals(other.steps, steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,summary,patientPositioning,examinerPositioning,const DeepCollectionEquality().hash(subsections),const DeepCollectionEquality().hash(steps));

@override
String toString() {
  return 'ExaminationSectionDto(id: $id, title: $title, summary: $summary, patientPositioning: $patientPositioning, examinerPositioning: $examinerPositioning, subsections: $subsections, steps: $steps)';
}


}

/// @nodoc
abstract mixin class $ExaminationSectionDtoCopyWith<$Res>  {
  factory $ExaminationSectionDtoCopyWith(ExaminationSectionDto value, $Res Function(ExaminationSectionDto) _then) = _$ExaminationSectionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String summary, String? patientPositioning, String? examinerPositioning, List<ExaminationSectionDto> subsections, List<ExaminationStepDto> steps
});




}
/// @nodoc
class _$ExaminationSectionDtoCopyWithImpl<$Res>
    implements $ExaminationSectionDtoCopyWith<$Res> {
  _$ExaminationSectionDtoCopyWithImpl(this._self, this._then);

  final ExaminationSectionDto _self;
  final $Res Function(ExaminationSectionDto) _then;

/// Create a copy of ExaminationSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? patientPositioning = freezed,Object? examinerPositioning = freezed,Object? subsections = null,Object? steps = null,}) {
  return _then(ExaminationSectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,patientPositioning: freezed == patientPositioning ? _self.patientPositioning : patientPositioning // ignore: cast_nullable_to_non_nullable
as String?,examinerPositioning: freezed == examinerPositioning ? _self.examinerPositioning : examinerPositioning // ignore: cast_nullable_to_non_nullable
as String?,subsections: null == subsections ? _self.subsections : subsections // ignore: cast_nullable_to_non_nullable
as List<ExaminationSectionDto>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<ExaminationStepDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationSectionDto].
extension ExaminationSectionDtoPatterns on ExaminationSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String? patientPositioning,  String? examinerPositioning,  List<ExaminationSectionDto> subsections,  List<ExaminationStepDto> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationSectionDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.patientPositioning,_that.examinerPositioning,_that.subsections,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  String? patientPositioning,  String? examinerPositioning,  List<ExaminationSectionDto> subsections,  List<ExaminationStepDto> steps)  $default,) {final _that = this;
switch (_that) {
case _ExaminationSectionDto():
return $default(_that.id,_that.title,_that.summary,_that.patientPositioning,_that.examinerPositioning,_that.subsections,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String summary,  String? patientPositioning,  String? examinerPositioning,  List<ExaminationSectionDto> subsections,  List<ExaminationStepDto> steps)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationSectionDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.patientPositioning,_that.examinerPositioning,_that.subsections,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExaminationSectionDto implements ExaminationSectionDto {
  const _ExaminationSectionDto({required this.id, required this.title, required this.summary, this.patientPositioning, this.examinerPositioning,  List<ExaminationSectionDto> subsections = const <ExaminationSectionDto>[],  List<ExaminationStepDto> steps = const <ExaminationStepDto>[]}): _subsections = subsections,_steps = steps;
  factory _ExaminationSectionDto.fromJson(Map<String, dynamic> json) => _$ExaminationSectionDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String summary;
@override final  String? patientPositioning;
@override final  String? examinerPositioning;
 final  List<ExaminationSectionDto> _subsections;
@override@JsonKey() List<ExaminationSectionDto> get subsections {
  if (_subsections is EqualUnmodifiableListView) return _subsections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subsections);
}

 final  List<ExaminationStepDto> _steps;
@override@JsonKey() List<ExaminationStepDto> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of ExaminationSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationSectionDtoCopyWith<_ExaminationSectionDto> get copyWith => __$ExaminationSectionDtoCopyWithImpl<_ExaminationSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExaminationSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationSectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.patientPositioning, patientPositioning) || other.patientPositioning == patientPositioning)&&(identical(other.examinerPositioning, examinerPositioning) || other.examinerPositioning == examinerPositioning)&&const DeepCollectionEquality().equals(other._subsections, _subsections)&&const DeepCollectionEquality().equals(other._steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,summary,patientPositioning,examinerPositioning,const DeepCollectionEquality().hash(_subsections),const DeepCollectionEquality().hash(_steps));

@override
String toString() {
  return 'ExaminationSectionDto(id: $id, title: $title, summary: $summary, patientPositioning: $patientPositioning, examinerPositioning: $examinerPositioning, subsections: $subsections, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$ExaminationSectionDtoCopyWith<$Res> implements $ExaminationSectionDtoCopyWith<$Res> {
  factory _$ExaminationSectionDtoCopyWith(_ExaminationSectionDto value, $Res Function(_ExaminationSectionDto) _then) = __$ExaminationSectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String summary, String? patientPositioning, String? examinerPositioning, List<ExaminationSectionDto> subsections, List<ExaminationStepDto> steps
});




}
/// @nodoc
class __$ExaminationSectionDtoCopyWithImpl<$Res>
    implements _$ExaminationSectionDtoCopyWith<$Res> {
  __$ExaminationSectionDtoCopyWithImpl(this._self, this._then);

  final _ExaminationSectionDto _self;
  final $Res Function(_ExaminationSectionDto) _then;

/// Create a copy of ExaminationSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? patientPositioning = freezed,Object? examinerPositioning = freezed,Object? subsections = null,Object? steps = null,}) {
  return _then(_ExaminationSectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,patientPositioning: freezed == patientPositioning ? _self.patientPositioning : patientPositioning // ignore: cast_nullable_to_non_nullable
as String?,examinerPositioning: freezed == examinerPositioning ? _self.examinerPositioning : examinerPositioning // ignore: cast_nullable_to_non_nullable
as String?,subsections: null == subsections ? _self._subsections : subsections // ignore: cast_nullable_to_non_nullable
as List<ExaminationSectionDto>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<ExaminationStepDto>,
  ));
}


}


/// @nodoc
mixin _$ExaminationStepDto {

 String get id; String get title; String get cue; String get technique; List<String> get techniqueSteps; String? get patientPositioning; String? get examinerPositioning; String? get rationale; String? get normal;@StepAbnormalityJsonConverter() List<StepAbnormality> get abnormal; List<String> get mistakes; List<MediaAssetDto> get media;
/// Create a copy of ExaminationStepDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExaminationStepDtoCopyWith<ExaminationStepDto> get copyWith => _$ExaminationStepDtoCopyWithImpl<ExaminationStepDto>(this as ExaminationStepDto, _$identity);

  /// Serializes this ExaminationStepDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExaminationStepDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cue, cue) || other.cue == cue)&&(identical(other.technique, technique) || other.technique == technique)&&const DeepCollectionEquality().equals(other.techniqueSteps, techniqueSteps)&&(identical(other.patientPositioning, patientPositioning) || other.patientPositioning == patientPositioning)&&(identical(other.examinerPositioning, examinerPositioning) || other.examinerPositioning == examinerPositioning)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.normal, normal) || other.normal == normal)&&const DeepCollectionEquality().equals(other.abnormal, abnormal)&&const DeepCollectionEquality().equals(other.mistakes, mistakes)&&const DeepCollectionEquality().equals(other.media, media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,cue,technique,const DeepCollectionEquality().hash(techniqueSteps),patientPositioning,examinerPositioning,rationale,normal,const DeepCollectionEquality().hash(abnormal),const DeepCollectionEquality().hash(mistakes),const DeepCollectionEquality().hash(media));

@override
String toString() {
  return 'ExaminationStepDto(id: $id, title: $title, cue: $cue, technique: $technique, techniqueSteps: $techniqueSteps, patientPositioning: $patientPositioning, examinerPositioning: $examinerPositioning, rationale: $rationale, normal: $normal, abnormal: $abnormal, mistakes: $mistakes, media: $media)';
}


}

/// @nodoc
abstract mixin class $ExaminationStepDtoCopyWith<$Res>  {
  factory $ExaminationStepDtoCopyWith(ExaminationStepDto value, $Res Function(ExaminationStepDto) _then) = _$ExaminationStepDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String cue, String technique, List<String> techniqueSteps, String? patientPositioning, String? examinerPositioning, String? rationale, String? normal,@StepAbnormalityJsonConverter() List<StepAbnormality> abnormal, List<String> mistakes, List<MediaAssetDto> media
});




}
/// @nodoc
class _$ExaminationStepDtoCopyWithImpl<$Res>
    implements $ExaminationStepDtoCopyWith<$Res> {
  _$ExaminationStepDtoCopyWithImpl(this._self, this._then);

  final ExaminationStepDto _self;
  final $Res Function(ExaminationStepDto) _then;

/// Create a copy of ExaminationStepDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cue = null,Object? technique = null,Object? techniqueSteps = null,Object? patientPositioning = freezed,Object? examinerPositioning = freezed,Object? rationale = freezed,Object? normal = freezed,Object? abnormal = null,Object? mistakes = null,Object? media = null,}) {
  return _then(ExaminationStepDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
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
as List<MediaAssetDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExaminationStepDto].
extension ExaminationStepDtoPatterns on ExaminationStepDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExaminationStepDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExaminationStepDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExaminationStepDto value)  $default,){
final _that = this;
switch (_that) {
case _ExaminationStepDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExaminationStepDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExaminationStepDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String cue,  String technique,  List<String> techniqueSteps,  String? patientPositioning,  String? examinerPositioning,  String? rationale,  String? normal, @StepAbnormalityJsonConverter()  List<StepAbnormality> abnormal,  List<String> mistakes,  List<MediaAssetDto> media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExaminationStepDto() when $default != null:
return $default(_that.id,_that.title,_that.cue,_that.technique,_that.techniqueSteps,_that.patientPositioning,_that.examinerPositioning,_that.rationale,_that.normal,_that.abnormal,_that.mistakes,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String cue,  String technique,  List<String> techniqueSteps,  String? patientPositioning,  String? examinerPositioning,  String? rationale,  String? normal, @StepAbnormalityJsonConverter()  List<StepAbnormality> abnormal,  List<String> mistakes,  List<MediaAssetDto> media)  $default,) {final _that = this;
switch (_that) {
case _ExaminationStepDto():
return $default(_that.id,_that.title,_that.cue,_that.technique,_that.techniqueSteps,_that.patientPositioning,_that.examinerPositioning,_that.rationale,_that.normal,_that.abnormal,_that.mistakes,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String cue,  String technique,  List<String> techniqueSteps,  String? patientPositioning,  String? examinerPositioning,  String? rationale,  String? normal, @StepAbnormalityJsonConverter()  List<StepAbnormality> abnormal,  List<String> mistakes,  List<MediaAssetDto> media)?  $default,) {final _that = this;
switch (_that) {
case _ExaminationStepDto() when $default != null:
return $default(_that.id,_that.title,_that.cue,_that.technique,_that.techniqueSteps,_that.patientPositioning,_that.examinerPositioning,_that.rationale,_that.normal,_that.abnormal,_that.mistakes,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExaminationStepDto implements ExaminationStepDto {
  const _ExaminationStepDto({required this.id, required this.title, required this.cue, required this.technique,  List<String> techniqueSteps = const <String>[], this.patientPositioning, this.examinerPositioning, this.rationale, this.normal, @StepAbnormalityJsonConverter()  List<StepAbnormality> abnormal = const <StepAbnormality>[],  List<String> mistakes = const <String>[],  List<MediaAssetDto> media = const <MediaAssetDto>[]}): _techniqueSteps = techniqueSteps,_abnormal = abnormal,_mistakes = mistakes,_media = media;
  factory _ExaminationStepDto.fromJson(Map<String, dynamic> json) => _$ExaminationStepDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String cue;
@override final  String technique;
 final  List<String> _techniqueSteps;
@override@JsonKey() List<String> get techniqueSteps {
  if (_techniqueSteps is EqualUnmodifiableListView) return _techniqueSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_techniqueSteps);
}

@override final  String? patientPositioning;
@override final  String? examinerPositioning;
@override final  String? rationale;
@override final  String? normal;
 final  List<StepAbnormality> _abnormal;
@override@JsonKey()@StepAbnormalityJsonConverter() List<StepAbnormality> get abnormal {
  if (_abnormal is EqualUnmodifiableListView) return _abnormal;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abnormal);
}

 final  List<String> _mistakes;
@override@JsonKey() List<String> get mistakes {
  if (_mistakes is EqualUnmodifiableListView) return _mistakes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mistakes);
}

 final  List<MediaAssetDto> _media;
@override@JsonKey() List<MediaAssetDto> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}


/// Create a copy of ExaminationStepDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExaminationStepDtoCopyWith<_ExaminationStepDto> get copyWith => __$ExaminationStepDtoCopyWithImpl<_ExaminationStepDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExaminationStepDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExaminationStepDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cue, cue) || other.cue == cue)&&(identical(other.technique, technique) || other.technique == technique)&&const DeepCollectionEquality().equals(other._techniqueSteps, _techniqueSteps)&&(identical(other.patientPositioning, patientPositioning) || other.patientPositioning == patientPositioning)&&(identical(other.examinerPositioning, examinerPositioning) || other.examinerPositioning == examinerPositioning)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.normal, normal) || other.normal == normal)&&const DeepCollectionEquality().equals(other._abnormal, _abnormal)&&const DeepCollectionEquality().equals(other._mistakes, _mistakes)&&const DeepCollectionEquality().equals(other._media, _media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,cue,technique,const DeepCollectionEquality().hash(_techniqueSteps),patientPositioning,examinerPositioning,rationale,normal,const DeepCollectionEquality().hash(_abnormal),const DeepCollectionEquality().hash(_mistakes),const DeepCollectionEquality().hash(_media));

@override
String toString() {
  return 'ExaminationStepDto(id: $id, title: $title, cue: $cue, technique: $technique, techniqueSteps: $techniqueSteps, patientPositioning: $patientPositioning, examinerPositioning: $examinerPositioning, rationale: $rationale, normal: $normal, abnormal: $abnormal, mistakes: $mistakes, media: $media)';
}


}

/// @nodoc
abstract mixin class _$ExaminationStepDtoCopyWith<$Res> implements $ExaminationStepDtoCopyWith<$Res> {
  factory _$ExaminationStepDtoCopyWith(_ExaminationStepDto value, $Res Function(_ExaminationStepDto) _then) = __$ExaminationStepDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String cue, String technique, List<String> techniqueSteps, String? patientPositioning, String? examinerPositioning, String? rationale, String? normal,@StepAbnormalityJsonConverter() List<StepAbnormality> abnormal, List<String> mistakes, List<MediaAssetDto> media
});




}
/// @nodoc
class __$ExaminationStepDtoCopyWithImpl<$Res>
    implements _$ExaminationStepDtoCopyWith<$Res> {
  __$ExaminationStepDtoCopyWithImpl(this._self, this._then);

  final _ExaminationStepDto _self;
  final $Res Function(_ExaminationStepDto) _then;

/// Create a copy of ExaminationStepDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cue = null,Object? technique = null,Object? techniqueSteps = null,Object? patientPositioning = freezed,Object? examinerPositioning = freezed,Object? rationale = freezed,Object? normal = freezed,Object? abnormal = null,Object? mistakes = null,Object? media = null,}) {
  return _then(_ExaminationStepDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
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
as List<MediaAssetDto>,
  ));
}


}


/// @nodoc
mixin _$ClinicalSignDto {

 String get id; String get systemId; String get name; String get definition; String get howToIdentify; String get examinationTechnique; String? get normalVsAbnormal; String get clinicalSignificance; List<String> get commonAssociations; List<String> get linkedExaminationIds; List<MediaAssetDto> get media; ReviewStatus get reviewStatus; int get sortOrder;
/// Create a copy of ClinicalSignDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClinicalSignDtoCopyWith<ClinicalSignDto> get copyWith => _$ClinicalSignDtoCopyWithImpl<ClinicalSignDto>(this as ClinicalSignDto, _$identity);

  /// Serializes this ClinicalSignDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClinicalSignDto&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.howToIdentify, howToIdentify) || other.howToIdentify == howToIdentify)&&(identical(other.examinationTechnique, examinationTechnique) || other.examinationTechnique == examinationTechnique)&&(identical(other.normalVsAbnormal, normalVsAbnormal) || other.normalVsAbnormal == normalVsAbnormal)&&(identical(other.clinicalSignificance, clinicalSignificance) || other.clinicalSignificance == clinicalSignificance)&&const DeepCollectionEquality().equals(other.commonAssociations, commonAssociations)&&const DeepCollectionEquality().equals(other.linkedExaminationIds, linkedExaminationIds)&&const DeepCollectionEquality().equals(other.media, media)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,systemId,name,definition,howToIdentify,examinationTechnique,normalVsAbnormal,clinicalSignificance,const DeepCollectionEquality().hash(commonAssociations),const DeepCollectionEquality().hash(linkedExaminationIds),const DeepCollectionEquality().hash(media),reviewStatus,sortOrder);

@override
String toString() {
  return 'ClinicalSignDto(id: $id, systemId: $systemId, name: $name, definition: $definition, howToIdentify: $howToIdentify, examinationTechnique: $examinationTechnique, normalVsAbnormal: $normalVsAbnormal, clinicalSignificance: $clinicalSignificance, commonAssociations: $commonAssociations, linkedExaminationIds: $linkedExaminationIds, media: $media, reviewStatus: $reviewStatus, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $ClinicalSignDtoCopyWith<$Res>  {
  factory $ClinicalSignDtoCopyWith(ClinicalSignDto value, $Res Function(ClinicalSignDto) _then) = _$ClinicalSignDtoCopyWithImpl;
@useResult
$Res call({
 String id, String systemId, String name, String definition, String howToIdentify, String examinationTechnique, String? normalVsAbnormal, String clinicalSignificance, List<String> commonAssociations, List<String> linkedExaminationIds, List<MediaAssetDto> media, ReviewStatus reviewStatus, int sortOrder
});




}
/// @nodoc
class _$ClinicalSignDtoCopyWithImpl<$Res>
    implements $ClinicalSignDtoCopyWith<$Res> {
  _$ClinicalSignDtoCopyWithImpl(this._self, this._then);

  final ClinicalSignDto _self;
  final $Res Function(ClinicalSignDto) _then;

/// Create a copy of ClinicalSignDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? systemId = null,Object? name = null,Object? definition = null,Object? howToIdentify = null,Object? examinationTechnique = null,Object? normalVsAbnormal = freezed,Object? clinicalSignificance = null,Object? commonAssociations = null,Object? linkedExaminationIds = null,Object? media = null,Object? reviewStatus = null,Object? sortOrder = null,}) {
  return _then(ClinicalSignDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,howToIdentify: null == howToIdentify ? _self.howToIdentify : howToIdentify // ignore: cast_nullable_to_non_nullable
as String,examinationTechnique: null == examinationTechnique ? _self.examinationTechnique : examinationTechnique // ignore: cast_nullable_to_non_nullable
as String,normalVsAbnormal: freezed == normalVsAbnormal ? _self.normalVsAbnormal : normalVsAbnormal // ignore: cast_nullable_to_non_nullable
as String?,clinicalSignificance: null == clinicalSignificance ? _self.clinicalSignificance : clinicalSignificance // ignore: cast_nullable_to_non_nullable
as String,commonAssociations: null == commonAssociations ? _self.commonAssociations : commonAssociations // ignore: cast_nullable_to_non_nullable
as List<String>,linkedExaminationIds: null == linkedExaminationIds ? _self.linkedExaminationIds : linkedExaminationIds // ignore: cast_nullable_to_non_nullable
as List<String>,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<MediaAssetDto>,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ClinicalSignDto].
extension ClinicalSignDtoPatterns on ClinicalSignDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClinicalSignDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClinicalSignDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClinicalSignDto value)  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClinicalSignDto value)?  $default,){
final _that = this;
switch (_that) {
case _ClinicalSignDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String systemId,  String name,  String definition,  String howToIdentify,  String examinationTechnique,  String? normalVsAbnormal,  String clinicalSignificance,  List<String> commonAssociations,  List<String> linkedExaminationIds,  List<MediaAssetDto> media,  ReviewStatus reviewStatus,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClinicalSignDto() when $default != null:
return $default(_that.id,_that.systemId,_that.name,_that.definition,_that.howToIdentify,_that.examinationTechnique,_that.normalVsAbnormal,_that.clinicalSignificance,_that.commonAssociations,_that.linkedExaminationIds,_that.media,_that.reviewStatus,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String systemId,  String name,  String definition,  String howToIdentify,  String examinationTechnique,  String? normalVsAbnormal,  String clinicalSignificance,  List<String> commonAssociations,  List<String> linkedExaminationIds,  List<MediaAssetDto> media,  ReviewStatus reviewStatus,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignDto():
return $default(_that.id,_that.systemId,_that.name,_that.definition,_that.howToIdentify,_that.examinationTechnique,_that.normalVsAbnormal,_that.clinicalSignificance,_that.commonAssociations,_that.linkedExaminationIds,_that.media,_that.reviewStatus,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String systemId,  String name,  String definition,  String howToIdentify,  String examinationTechnique,  String? normalVsAbnormal,  String clinicalSignificance,  List<String> commonAssociations,  List<String> linkedExaminationIds,  List<MediaAssetDto> media,  ReviewStatus reviewStatus,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _ClinicalSignDto() when $default != null:
return $default(_that.id,_that.systemId,_that.name,_that.definition,_that.howToIdentify,_that.examinationTechnique,_that.normalVsAbnormal,_that.clinicalSignificance,_that.commonAssociations,_that.linkedExaminationIds,_that.media,_that.reviewStatus,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClinicalSignDto implements ClinicalSignDto {
  const _ClinicalSignDto({required this.id, required this.systemId, required this.name, required this.definition, required this.howToIdentify, required this.examinationTechnique, this.normalVsAbnormal, required this.clinicalSignificance,  List<String> commonAssociations = const <String>[],  List<String> linkedExaminationIds = const <String>[],  List<MediaAssetDto> media = const <MediaAssetDto>[], this.reviewStatus = ReviewStatus.pendingClinicalReview, this.sortOrder = 0}): _commonAssociations = commonAssociations,_linkedExaminationIds = linkedExaminationIds,_media = media;
  factory _ClinicalSignDto.fromJson(Map<String, dynamic> json) => _$ClinicalSignDtoFromJson(json);

@override final  String id;
@override final  String systemId;
@override final  String name;
@override final  String definition;
@override final  String howToIdentify;
@override final  String examinationTechnique;
@override final  String? normalVsAbnormal;
@override final  String clinicalSignificance;
 final  List<String> _commonAssociations;
@override@JsonKey() List<String> get commonAssociations {
  if (_commonAssociations is EqualUnmodifiableListView) return _commonAssociations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonAssociations);
}

 final  List<String> _linkedExaminationIds;
@override@JsonKey() List<String> get linkedExaminationIds {
  if (_linkedExaminationIds is EqualUnmodifiableListView) return _linkedExaminationIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_linkedExaminationIds);
}

 final  List<MediaAssetDto> _media;
@override@JsonKey() List<MediaAssetDto> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override@JsonKey() final  ReviewStatus reviewStatus;
@override@JsonKey() final  int sortOrder;

/// Create a copy of ClinicalSignDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClinicalSignDtoCopyWith<_ClinicalSignDto> get copyWith => __$ClinicalSignDtoCopyWithImpl<_ClinicalSignDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClinicalSignDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClinicalSignDto&&(identical(other.id, id) || other.id == id)&&(identical(other.systemId, systemId) || other.systemId == systemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.howToIdentify, howToIdentify) || other.howToIdentify == howToIdentify)&&(identical(other.examinationTechnique, examinationTechnique) || other.examinationTechnique == examinationTechnique)&&(identical(other.normalVsAbnormal, normalVsAbnormal) || other.normalVsAbnormal == normalVsAbnormal)&&(identical(other.clinicalSignificance, clinicalSignificance) || other.clinicalSignificance == clinicalSignificance)&&const DeepCollectionEquality().equals(other._commonAssociations, _commonAssociations)&&const DeepCollectionEquality().equals(other._linkedExaminationIds, _linkedExaminationIds)&&const DeepCollectionEquality().equals(other._media, _media)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,systemId,name,definition,howToIdentify,examinationTechnique,normalVsAbnormal,clinicalSignificance,const DeepCollectionEquality().hash(_commonAssociations),const DeepCollectionEquality().hash(_linkedExaminationIds),const DeepCollectionEquality().hash(_media),reviewStatus,sortOrder);

@override
String toString() {
  return 'ClinicalSignDto(id: $id, systemId: $systemId, name: $name, definition: $definition, howToIdentify: $howToIdentify, examinationTechnique: $examinationTechnique, normalVsAbnormal: $normalVsAbnormal, clinicalSignificance: $clinicalSignificance, commonAssociations: $commonAssociations, linkedExaminationIds: $linkedExaminationIds, media: $media, reviewStatus: $reviewStatus, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$ClinicalSignDtoCopyWith<$Res> implements $ClinicalSignDtoCopyWith<$Res> {
  factory _$ClinicalSignDtoCopyWith(_ClinicalSignDto value, $Res Function(_ClinicalSignDto) _then) = __$ClinicalSignDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String systemId, String name, String definition, String howToIdentify, String examinationTechnique, String? normalVsAbnormal, String clinicalSignificance, List<String> commonAssociations, List<String> linkedExaminationIds, List<MediaAssetDto> media, ReviewStatus reviewStatus, int sortOrder
});




}
/// @nodoc
class __$ClinicalSignDtoCopyWithImpl<$Res>
    implements _$ClinicalSignDtoCopyWith<$Res> {
  __$ClinicalSignDtoCopyWithImpl(this._self, this._then);

  final _ClinicalSignDto _self;
  final $Res Function(_ClinicalSignDto) _then;

/// Create a copy of ClinicalSignDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? systemId = null,Object? name = null,Object? definition = null,Object? howToIdentify = null,Object? examinationTechnique = null,Object? normalVsAbnormal = freezed,Object? clinicalSignificance = null,Object? commonAssociations = null,Object? linkedExaminationIds = null,Object? media = null,Object? reviewStatus = null,Object? sortOrder = null,}) {
  return _then(_ClinicalSignDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,systemId: null == systemId ? _self.systemId : systemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,howToIdentify: null == howToIdentify ? _self.howToIdentify : howToIdentify // ignore: cast_nullable_to_non_nullable
as String,examinationTechnique: null == examinationTechnique ? _self.examinationTechnique : examinationTechnique // ignore: cast_nullable_to_non_nullable
as String,normalVsAbnormal: freezed == normalVsAbnormal ? _self.normalVsAbnormal : normalVsAbnormal // ignore: cast_nullable_to_non_nullable
as String?,clinicalSignificance: null == clinicalSignificance ? _self.clinicalSignificance : clinicalSignificance // ignore: cast_nullable_to_non_nullable
as String,commonAssociations: null == commonAssociations ? _self._commonAssociations : commonAssociations // ignore: cast_nullable_to_non_nullable
as List<String>,linkedExaminationIds: null == linkedExaminationIds ? _self._linkedExaminationIds : linkedExaminationIds // ignore: cast_nullable_to_non_nullable
as List<String>,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<MediaAssetDto>,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MediaAssetDto {

 String get id; MediaType get type; String get title; String get caption; String? get assetPath; String? get remoteUrl; bool get isPlaceholder; List<String> get guideSteps;
/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAssetDtoCopyWith<MediaAssetDto> get copyWith => _$MediaAssetDtoCopyWithImpl<MediaAssetDto>(this as MediaAssetDto, _$identity);

  /// Serializes this MediaAssetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAssetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath)&&(identical(other.remoteUrl, remoteUrl) || other.remoteUrl == remoteUrl)&&(identical(other.isPlaceholder, isPlaceholder) || other.isPlaceholder == isPlaceholder)&&const DeepCollectionEquality().equals(other.guideSteps, guideSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,title,caption,assetPath,remoteUrl,isPlaceholder,const DeepCollectionEquality().hash(guideSteps));

@override
String toString() {
  return 'MediaAssetDto(id: $id, type: $type, title: $title, caption: $caption, assetPath: $assetPath, remoteUrl: $remoteUrl, isPlaceholder: $isPlaceholder, guideSteps: $guideSteps)';
}


}

/// @nodoc
abstract mixin class $MediaAssetDtoCopyWith<$Res>  {
  factory $MediaAssetDtoCopyWith(MediaAssetDto value, $Res Function(MediaAssetDto) _then) = _$MediaAssetDtoCopyWithImpl;
@useResult
$Res call({
 String id, MediaType type, String title, String caption, String? assetPath, String? remoteUrl, bool isPlaceholder, List<String> guideSteps
});




}
/// @nodoc
class _$MediaAssetDtoCopyWithImpl<$Res>
    implements $MediaAssetDtoCopyWith<$Res> {
  _$MediaAssetDtoCopyWithImpl(this._self, this._then);

  final MediaAssetDto _self;
  final $Res Function(MediaAssetDto) _then;

/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? caption = null,Object? assetPath = freezed,Object? remoteUrl = freezed,Object? isPlaceholder = null,Object? guideSteps = null,}) {
  return _then(MediaAssetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,assetPath: freezed == assetPath ? _self.assetPath : assetPath // ignore: cast_nullable_to_non_nullable
as String?,remoteUrl: freezed == remoteUrl ? _self.remoteUrl : remoteUrl // ignore: cast_nullable_to_non_nullable
as String?,isPlaceholder: null == isPlaceholder ? _self.isPlaceholder : isPlaceholder // ignore: cast_nullable_to_non_nullable
as bool,guideSteps: null == guideSteps ? _self.guideSteps : guideSteps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaAssetDto].
extension MediaAssetDtoPatterns on MediaAssetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaAssetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaAssetDto value)  $default,){
final _that = this;
switch (_that) {
case _MediaAssetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaAssetDto value)?  $default,){
final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  MediaType type,  String title,  String caption,  String? assetPath,  String? remoteUrl,  bool isPlaceholder,  List<String> guideSteps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.caption,_that.assetPath,_that.remoteUrl,_that.isPlaceholder,_that.guideSteps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  MediaType type,  String title,  String caption,  String? assetPath,  String? remoteUrl,  bool isPlaceholder,  List<String> guideSteps)  $default,) {final _that = this;
switch (_that) {
case _MediaAssetDto():
return $default(_that.id,_that.type,_that.title,_that.caption,_that.assetPath,_that.remoteUrl,_that.isPlaceholder,_that.guideSteps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  MediaType type,  String title,  String caption,  String? assetPath,  String? remoteUrl,  bool isPlaceholder,  List<String> guideSteps)?  $default,) {final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.caption,_that.assetPath,_that.remoteUrl,_that.isPlaceholder,_that.guideSteps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaAssetDto implements MediaAssetDto {
  const _MediaAssetDto({required this.id, required this.type, required this.title, required this.caption, this.assetPath, this.remoteUrl, this.isPlaceholder = true,  List<String> guideSteps = const <String>[]}): _guideSteps = guideSteps;
  factory _MediaAssetDto.fromJson(Map<String, dynamic> json) => _$MediaAssetDtoFromJson(json);

@override final  String id;
@override final  MediaType type;
@override final  String title;
@override final  String caption;
@override final  String? assetPath;
@override final  String? remoteUrl;
@override@JsonKey() final  bool isPlaceholder;
 final  List<String> _guideSteps;
@override@JsonKey() List<String> get guideSteps {
  if (_guideSteps is EqualUnmodifiableListView) return _guideSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guideSteps);
}


/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaAssetDtoCopyWith<_MediaAssetDto> get copyWith => __$MediaAssetDtoCopyWithImpl<_MediaAssetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaAssetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaAssetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath)&&(identical(other.remoteUrl, remoteUrl) || other.remoteUrl == remoteUrl)&&(identical(other.isPlaceholder, isPlaceholder) || other.isPlaceholder == isPlaceholder)&&const DeepCollectionEquality().equals(other._guideSteps, _guideSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,title,caption,assetPath,remoteUrl,isPlaceholder,const DeepCollectionEquality().hash(_guideSteps));

@override
String toString() {
  return 'MediaAssetDto(id: $id, type: $type, title: $title, caption: $caption, assetPath: $assetPath, remoteUrl: $remoteUrl, isPlaceholder: $isPlaceholder, guideSteps: $guideSteps)';
}


}

/// @nodoc
abstract mixin class _$MediaAssetDtoCopyWith<$Res> implements $MediaAssetDtoCopyWith<$Res> {
  factory _$MediaAssetDtoCopyWith(_MediaAssetDto value, $Res Function(_MediaAssetDto) _then) = __$MediaAssetDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, MediaType type, String title, String caption, String? assetPath, String? remoteUrl, bool isPlaceholder, List<String> guideSteps
});




}
/// @nodoc
class __$MediaAssetDtoCopyWithImpl<$Res>
    implements _$MediaAssetDtoCopyWith<$Res> {
  __$MediaAssetDtoCopyWithImpl(this._self, this._then);

  final _MediaAssetDto _self;
  final $Res Function(_MediaAssetDto) _then;

/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? caption = null,Object? assetPath = freezed,Object? remoteUrl = freezed,Object? isPlaceholder = null,Object? guideSteps = null,}) {
  return _then(_MediaAssetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,assetPath: freezed == assetPath ? _self.assetPath : assetPath // ignore: cast_nullable_to_non_nullable
as String?,remoteUrl: freezed == remoteUrl ? _self.remoteUrl : remoteUrl // ignore: cast_nullable_to_non_nullable
as String?,isPlaceholder: null == isPlaceholder ? _self.isPlaceholder : isPlaceholder // ignore: cast_nullable_to_non_nullable
as bool,guideSteps: null == guideSteps ? _self._guideSteps : guideSteps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$InterpretationFindingDto {

 String get id; String get finding; FindingCategory get category; String get significance; String? get linkedSignId;
/// Create a copy of InterpretationFindingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InterpretationFindingDtoCopyWith<InterpretationFindingDto> get copyWith => _$InterpretationFindingDtoCopyWithImpl<InterpretationFindingDto>(this as InterpretationFindingDto, _$identity);

  /// Serializes this InterpretationFindingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InterpretationFindingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.finding, finding) || other.finding == finding)&&(identical(other.category, category) || other.category == category)&&(identical(other.significance, significance) || other.significance == significance)&&(identical(other.linkedSignId, linkedSignId) || other.linkedSignId == linkedSignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,finding,category,significance,linkedSignId);

@override
String toString() {
  return 'InterpretationFindingDto(id: $id, finding: $finding, category: $category, significance: $significance, linkedSignId: $linkedSignId)';
}


}

/// @nodoc
abstract mixin class $InterpretationFindingDtoCopyWith<$Res>  {
  factory $InterpretationFindingDtoCopyWith(InterpretationFindingDto value, $Res Function(InterpretationFindingDto) _then) = _$InterpretationFindingDtoCopyWithImpl;
@useResult
$Res call({
 String id, String finding, FindingCategory category, String significance, String? linkedSignId
});




}
/// @nodoc
class _$InterpretationFindingDtoCopyWithImpl<$Res>
    implements $InterpretationFindingDtoCopyWith<$Res> {
  _$InterpretationFindingDtoCopyWithImpl(this._self, this._then);

  final InterpretationFindingDto _self;
  final $Res Function(InterpretationFindingDto) _then;

/// Create a copy of InterpretationFindingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? finding = null,Object? category = null,Object? significance = null,Object? linkedSignId = freezed,}) {
  return _then(InterpretationFindingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,finding: null == finding ? _self.finding : finding // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FindingCategory,significance: null == significance ? _self.significance : significance // ignore: cast_nullable_to_non_nullable
as String,linkedSignId: freezed == linkedSignId ? _self.linkedSignId : linkedSignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InterpretationFindingDto].
extension InterpretationFindingDtoPatterns on InterpretationFindingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InterpretationFindingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InterpretationFindingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InterpretationFindingDto value)  $default,){
final _that = this;
switch (_that) {
case _InterpretationFindingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InterpretationFindingDto value)?  $default,){
final _that = this;
switch (_that) {
case _InterpretationFindingDto() when $default != null:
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
case _InterpretationFindingDto() when $default != null:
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
case _InterpretationFindingDto():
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
case _InterpretationFindingDto() when $default != null:
return $default(_that.id,_that.finding,_that.category,_that.significance,_that.linkedSignId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InterpretationFindingDto implements InterpretationFindingDto {
  const _InterpretationFindingDto({required this.id, required this.finding, required this.category, required this.significance, this.linkedSignId});
  factory _InterpretationFindingDto.fromJson(Map<String, dynamic> json) => _$InterpretationFindingDtoFromJson(json);

@override final  String id;
@override final  String finding;
@override final  FindingCategory category;
@override final  String significance;
@override final  String? linkedSignId;

/// Create a copy of InterpretationFindingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InterpretationFindingDtoCopyWith<_InterpretationFindingDto> get copyWith => __$InterpretationFindingDtoCopyWithImpl<_InterpretationFindingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InterpretationFindingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InterpretationFindingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.finding, finding) || other.finding == finding)&&(identical(other.category, category) || other.category == category)&&(identical(other.significance, significance) || other.significance == significance)&&(identical(other.linkedSignId, linkedSignId) || other.linkedSignId == linkedSignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,finding,category,significance,linkedSignId);

@override
String toString() {
  return 'InterpretationFindingDto(id: $id, finding: $finding, category: $category, significance: $significance, linkedSignId: $linkedSignId)';
}


}

/// @nodoc
abstract mixin class _$InterpretationFindingDtoCopyWith<$Res> implements $InterpretationFindingDtoCopyWith<$Res> {
  factory _$InterpretationFindingDtoCopyWith(_InterpretationFindingDto value, $Res Function(_InterpretationFindingDto) _then) = __$InterpretationFindingDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String finding, FindingCategory category, String significance, String? linkedSignId
});




}
/// @nodoc
class __$InterpretationFindingDtoCopyWithImpl<$Res>
    implements _$InterpretationFindingDtoCopyWith<$Res> {
  __$InterpretationFindingDtoCopyWithImpl(this._self, this._then);

  final _InterpretationFindingDto _self;
  final $Res Function(_InterpretationFindingDto) _then;

/// Create a copy of InterpretationFindingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? finding = null,Object? category = null,Object? significance = null,Object? linkedSignId = freezed,}) {
  return _then(_InterpretationFindingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,finding: null == finding ? _self.finding : finding // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FindingCategory,significance: null == significance ? _self.significance : significance // ignore: cast_nullable_to_non_nullable
as String,linkedSignId: freezed == linkedSignId ? _self.linkedSignId : linkedSignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
