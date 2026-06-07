// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crop_photo_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CropPhotoDto {

@JsonKey(name: 'image_path') String get imagePath;@JsonKey(name: 'selected_ratio') String get selectedRatio; String? get prompt;
/// Create a copy of CropPhotoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CropPhotoDtoCopyWith<CropPhotoDto> get copyWith => _$CropPhotoDtoCopyWithImpl<CropPhotoDto>(this as CropPhotoDto, _$identity);

  /// Serializes this CropPhotoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CropPhotoDto&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio)&&(identical(other.prompt, prompt) || other.prompt == prompt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imagePath,selectedRatio,prompt);

@override
String toString() {
  return 'CropPhotoDto(imagePath: $imagePath, selectedRatio: $selectedRatio, prompt: $prompt)';
}


}

/// @nodoc
abstract mixin class $CropPhotoDtoCopyWith<$Res>  {
  factory $CropPhotoDtoCopyWith(CropPhotoDto value, $Res Function(CropPhotoDto) _then) = _$CropPhotoDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'image_path') String imagePath,@JsonKey(name: 'selected_ratio') String selectedRatio, String? prompt
});




}
/// @nodoc
class _$CropPhotoDtoCopyWithImpl<$Res>
    implements $CropPhotoDtoCopyWith<$Res> {
  _$CropPhotoDtoCopyWithImpl(this._self, this._then);

  final CropPhotoDto _self;
  final $Res Function(CropPhotoDto) _then;

/// Create a copy of CropPhotoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imagePath = null,Object? selectedRatio = null,Object? prompt = freezed,}) {
  return _then(_self.copyWith(
imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CropPhotoDto].
extension CropPhotoDtoPatterns on CropPhotoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CropPhotoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CropPhotoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CropPhotoDto value)  $default,){
final _that = this;
switch (_that) {
case _CropPhotoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CropPhotoDto value)?  $default,){
final _that = this;
switch (_that) {
case _CropPhotoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'image_path')  String imagePath, @JsonKey(name: 'selected_ratio')  String selectedRatio,  String? prompt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CropPhotoDto() when $default != null:
return $default(_that.imagePath,_that.selectedRatio,_that.prompt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'image_path')  String imagePath, @JsonKey(name: 'selected_ratio')  String selectedRatio,  String? prompt)  $default,) {final _that = this;
switch (_that) {
case _CropPhotoDto():
return $default(_that.imagePath,_that.selectedRatio,_that.prompt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'image_path')  String imagePath, @JsonKey(name: 'selected_ratio')  String selectedRatio,  String? prompt)?  $default,) {final _that = this;
switch (_that) {
case _CropPhotoDto() when $default != null:
return $default(_that.imagePath,_that.selectedRatio,_that.prompt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CropPhotoDto implements CropPhotoDto {
  const _CropPhotoDto({@JsonKey(name: 'image_path') required this.imagePath, @JsonKey(name: 'selected_ratio') required this.selectedRatio, this.prompt});
  factory _CropPhotoDto.fromJson(Map<String, dynamic> json) => _$CropPhotoDtoFromJson(json);

@override@JsonKey(name: 'image_path') final  String imagePath;
@override@JsonKey(name: 'selected_ratio') final  String selectedRatio;
@override final  String? prompt;

/// Create a copy of CropPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CropPhotoDtoCopyWith<_CropPhotoDto> get copyWith => __$CropPhotoDtoCopyWithImpl<_CropPhotoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CropPhotoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CropPhotoDto&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio)&&(identical(other.prompt, prompt) || other.prompt == prompt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imagePath,selectedRatio,prompt);

@override
String toString() {
  return 'CropPhotoDto(imagePath: $imagePath, selectedRatio: $selectedRatio, prompt: $prompt)';
}


}

/// @nodoc
abstract mixin class _$CropPhotoDtoCopyWith<$Res> implements $CropPhotoDtoCopyWith<$Res> {
  factory _$CropPhotoDtoCopyWith(_CropPhotoDto value, $Res Function(_CropPhotoDto) _then) = __$CropPhotoDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'image_path') String imagePath,@JsonKey(name: 'selected_ratio') String selectedRatio, String? prompt
});




}
/// @nodoc
class __$CropPhotoDtoCopyWithImpl<$Res>
    implements _$CropPhotoDtoCopyWith<$Res> {
  __$CropPhotoDtoCopyWithImpl(this._self, this._then);

  final _CropPhotoDto _self;
  final $Res Function(_CropPhotoDto) _then;

/// Create a copy of CropPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imagePath = null,Object? selectedRatio = null,Object? prompt = freezed,}) {
  return _then(_CropPhotoDto(
imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
