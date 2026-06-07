// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_gen_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoGenDto {

@JsonKey(name: 'id') String get id;@JsonKey(name: 'title') String get title;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;
/// Create a copy of VideoGenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoGenDtoCopyWith<VideoGenDto> get copyWith => _$VideoGenDtoCopyWithImpl<VideoGenDto>(this as VideoGenDto, _$identity);

  /// Serializes this VideoGenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoGenDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,thumbnailUrl);

@override
String toString() {
  return 'VideoGenDto(id: $id, title: $title, thumbnailUrl: $thumbnailUrl)';
}


}

/// @nodoc
abstract mixin class $VideoGenDtoCopyWith<$Res>  {
  factory $VideoGenDtoCopyWith(VideoGenDto value, $Res Function(VideoGenDto) _then) = _$VideoGenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'title') String title,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl
});




}
/// @nodoc
class _$VideoGenDtoCopyWithImpl<$Res>
    implements $VideoGenDtoCopyWith<$Res> {
  _$VideoGenDtoCopyWithImpl(this._self, this._then);

  final VideoGenDto _self;
  final $Res Function(VideoGenDto) _then;

/// Create a copy of VideoGenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? thumbnailUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoGenDto].
extension VideoGenDtoPatterns on VideoGenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoGenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoGenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoGenDto value)  $default,){
final _that = this;
switch (_that) {
case _VideoGenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoGenDto value)?  $default,){
final _that = this;
switch (_that) {
case _VideoGenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'title')  String title, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoGenDto() when $default != null:
return $default(_that.id,_that.title,_that.thumbnailUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'title')  String title, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl)  $default,) {final _that = this;
switch (_that) {
case _VideoGenDto():
return $default(_that.id,_that.title,_that.thumbnailUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'title')  String title, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl)?  $default,) {final _that = this;
switch (_that) {
case _VideoGenDto() when $default != null:
return $default(_that.id,_that.title,_that.thumbnailUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoGenDto implements VideoGenDto {
  const _VideoGenDto({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'title') required this.title, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl});
  factory _VideoGenDto.fromJson(Map<String, dynamic> json) => _$VideoGenDtoFromJson(json);

@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'title') final  String title;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;

/// Create a copy of VideoGenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoGenDtoCopyWith<_VideoGenDto> get copyWith => __$VideoGenDtoCopyWithImpl<_VideoGenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoGenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoGenDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,thumbnailUrl);

@override
String toString() {
  return 'VideoGenDto(id: $id, title: $title, thumbnailUrl: $thumbnailUrl)';
}


}

/// @nodoc
abstract mixin class _$VideoGenDtoCopyWith<$Res> implements $VideoGenDtoCopyWith<$Res> {
  factory _$VideoGenDtoCopyWith(_VideoGenDto value, $Res Function(_VideoGenDto) _then) = __$VideoGenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'title') String title,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl
});




}
/// @nodoc
class __$VideoGenDtoCopyWithImpl<$Res>
    implements _$VideoGenDtoCopyWith<$Res> {
  __$VideoGenDtoCopyWithImpl(this._self, this._then);

  final _VideoGenDto _self;
  final $Res Function(_VideoGenDto) _then;

/// Create a copy of VideoGenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? thumbnailUrl = freezed,}) {
  return _then(_VideoGenDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VideoGenSectionDto {

@JsonKey(name: 'id') String get id;@JsonKey(name: 'title') String get title;@JsonKey(name: 'items') List<VideoGenDto> get items;
/// Create a copy of VideoGenSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoGenSectionDtoCopyWith<VideoGenSectionDto> get copyWith => _$VideoGenSectionDtoCopyWithImpl<VideoGenSectionDto>(this as VideoGenSectionDto, _$identity);

  /// Serializes this VideoGenSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoGenSectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'VideoGenSectionDto(id: $id, title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class $VideoGenSectionDtoCopyWith<$Res>  {
  factory $VideoGenSectionDtoCopyWith(VideoGenSectionDto value, $Res Function(VideoGenSectionDto) _then) = _$VideoGenSectionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'title') String title,@JsonKey(name: 'items') List<VideoGenDto> items
});




}
/// @nodoc
class _$VideoGenSectionDtoCopyWithImpl<$Res>
    implements $VideoGenSectionDtoCopyWith<$Res> {
  _$VideoGenSectionDtoCopyWithImpl(this._self, this._then);

  final VideoGenSectionDto _self;
  final $Res Function(VideoGenSectionDto) _then;

/// Create a copy of VideoGenSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? items = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<VideoGenDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoGenSectionDto].
extension VideoGenSectionDtoPatterns on VideoGenSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoGenSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoGenSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoGenSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _VideoGenSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoGenSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _VideoGenSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'title')  String title, @JsonKey(name: 'items')  List<VideoGenDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoGenSectionDto() when $default != null:
return $default(_that.id,_that.title,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'title')  String title, @JsonKey(name: 'items')  List<VideoGenDto> items)  $default,) {final _that = this;
switch (_that) {
case _VideoGenSectionDto():
return $default(_that.id,_that.title,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'title')  String title, @JsonKey(name: 'items')  List<VideoGenDto> items)?  $default,) {final _that = this;
switch (_that) {
case _VideoGenSectionDto() when $default != null:
return $default(_that.id,_that.title,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoGenSectionDto implements VideoGenSectionDto {
  const _VideoGenSectionDto({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'title') required this.title, @JsonKey(name: 'items') required final  List<VideoGenDto> items}): _items = items;
  factory _VideoGenSectionDto.fromJson(Map<String, dynamic> json) => _$VideoGenSectionDtoFromJson(json);

@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'title') final  String title;
 final  List<VideoGenDto> _items;
@override@JsonKey(name: 'items') List<VideoGenDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of VideoGenSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoGenSectionDtoCopyWith<_VideoGenSectionDto> get copyWith => __$VideoGenSectionDtoCopyWithImpl<_VideoGenSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoGenSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoGenSectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'VideoGenSectionDto(id: $id, title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class _$VideoGenSectionDtoCopyWith<$Res> implements $VideoGenSectionDtoCopyWith<$Res> {
  factory _$VideoGenSectionDtoCopyWith(_VideoGenSectionDto value, $Res Function(_VideoGenSectionDto) _then) = __$VideoGenSectionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'title') String title,@JsonKey(name: 'items') List<VideoGenDto> items
});




}
/// @nodoc
class __$VideoGenSectionDtoCopyWithImpl<$Res>
    implements _$VideoGenSectionDtoCopyWith<$Res> {
  __$VideoGenSectionDtoCopyWithImpl(this._self, this._then);

  final _VideoGenSectionDto _self;
  final $Res Function(_VideoGenSectionDto) _then;

/// Create a copy of VideoGenSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? items = null,}) {
  return _then(_VideoGenSectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<VideoGenDto>,
  ));
}


}

// dart format on
