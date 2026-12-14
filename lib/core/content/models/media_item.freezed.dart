// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MediaItem {

 String get id; MediaType get type; String get title; String get caption; String? get assetPath; String? get remoteUrl; bool get isPlaceholder; List<String> get guideSteps;
/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaItemCopyWith<MediaItem> get copyWith => _$MediaItemCopyWithImpl<MediaItem>(this as MediaItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath)&&(identical(other.remoteUrl, remoteUrl) || other.remoteUrl == remoteUrl)&&(identical(other.isPlaceholder, isPlaceholder) || other.isPlaceholder == isPlaceholder)&&const DeepCollectionEquality().equals(other.guideSteps, guideSteps));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,title,caption,assetPath,remoteUrl,isPlaceholder,const DeepCollectionEquality().hash(guideSteps));

@override
String toString() {
  return 'MediaItem(id: $id, type: $type, title: $title, caption: $caption, assetPath: $assetPath, remoteUrl: $remoteUrl, isPlaceholder: $isPlaceholder, guideSteps: $guideSteps)';
}


}

/// @nodoc
abstract mixin class $MediaItemCopyWith<$Res>  {
  factory $MediaItemCopyWith(MediaItem value, $Res Function(MediaItem) _then) = _$MediaItemCopyWithImpl;
@useResult
$Res call({
 String id, MediaType type, String title, String caption, String? assetPath, String? remoteUrl, bool isPlaceholder, List<String> guideSteps
});




}
/// @nodoc
class _$MediaItemCopyWithImpl<$Res>
    implements $MediaItemCopyWith<$Res> {
  _$MediaItemCopyWithImpl(this._self, this._then);

  final MediaItem _self;
  final $Res Function(MediaItem) _then;

/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? caption = null,Object? assetPath = freezed,Object? remoteUrl = freezed,Object? isPlaceholder = null,Object? guideSteps = null,}) {
  return _then(MediaItem(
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


/// Adds pattern-matching-related methods to [MediaItem].
extension MediaItemPatterns on MediaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaItem value)  $default,){
final _that = this;
switch (_that) {
case _MediaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaItem value)?  $default,){
final _that = this;
switch (_that) {
case _MediaItem() when $default != null:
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
case _MediaItem() when $default != null:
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
case _MediaItem():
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
case _MediaItem() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.caption,_that.assetPath,_that.remoteUrl,_that.isPlaceholder,_that.guideSteps);case _:
  return null;

}
}

}

/// @nodoc


class _MediaItem implements MediaItem {
  const _MediaItem({required this.id, required this.type, required this.title, required this.caption, this.assetPath, this.remoteUrl, required this.isPlaceholder,  List<String> guideSteps = const <String>[]}): _guideSteps = guideSteps;
  

@override final  String id;
@override final  MediaType type;
@override final  String title;
@override final  String caption;
@override final  String? assetPath;
@override final  String? remoteUrl;
@override final  bool isPlaceholder;
 final  List<String> _guideSteps;
@override@JsonKey() List<String> get guideSteps {
  if (_guideSteps is EqualUnmodifiableListView) return _guideSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guideSteps);
}


/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaItemCopyWith<_MediaItem> get copyWith => __$MediaItemCopyWithImpl<_MediaItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath)&&(identical(other.remoteUrl, remoteUrl) || other.remoteUrl == remoteUrl)&&(identical(other.isPlaceholder, isPlaceholder) || other.isPlaceholder == isPlaceholder)&&const DeepCollectionEquality().equals(other._guideSteps, _guideSteps));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,title,caption,assetPath,remoteUrl,isPlaceholder,const DeepCollectionEquality().hash(_guideSteps));

@override
String toString() {
  return 'MediaItem(id: $id, type: $type, title: $title, caption: $caption, assetPath: $assetPath, remoteUrl: $remoteUrl, isPlaceholder: $isPlaceholder, guideSteps: $guideSteps)';
}


}

/// @nodoc
abstract mixin class _$MediaItemCopyWith<$Res> implements $MediaItemCopyWith<$Res> {
  factory _$MediaItemCopyWith(_MediaItem value, $Res Function(_MediaItem) _then) = __$MediaItemCopyWithImpl;
@override @useResult
$Res call({
 String id, MediaType type, String title, String caption, String? assetPath, String? remoteUrl, bool isPlaceholder, List<String> guideSteps
});




}
/// @nodoc
class __$MediaItemCopyWithImpl<$Res>
    implements _$MediaItemCopyWith<$Res> {
  __$MediaItemCopyWithImpl(this._self, this._then);

  final _MediaItem _self;
  final $Res Function(_MediaItem) _then;

/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? caption = null,Object? assetPath = freezed,Object? remoteUrl = freezed,Object? isPlaceholder = null,Object? guideSteps = null,}) {
  return _then(_MediaItem(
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

// dart format on
