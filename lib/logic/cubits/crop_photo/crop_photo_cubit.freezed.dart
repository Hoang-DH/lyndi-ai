// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crop_photo_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CropPhotoState {

 String get selectedRatio;
/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CropPhotoStateCopyWith<CropPhotoState> get copyWith => _$CropPhotoStateCopyWithImpl<CropPhotoState>(this as CropPhotoState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CropPhotoState&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio));
}


@override
int get hashCode => Object.hash(runtimeType,selectedRatio);

@override
String toString() {
  return 'CropPhotoState(selectedRatio: $selectedRatio)';
}


}

/// @nodoc
abstract mixin class $CropPhotoStateCopyWith<$Res>  {
  factory $CropPhotoStateCopyWith(CropPhotoState value, $Res Function(CropPhotoState) _then) = _$CropPhotoStateCopyWithImpl;
@useResult
$Res call({
 String selectedRatio
});




}
/// @nodoc
class _$CropPhotoStateCopyWithImpl<$Res>
    implements $CropPhotoStateCopyWith<$Res> {
  _$CropPhotoStateCopyWithImpl(this._self, this._then);

  final CropPhotoState _self;
  final $Res Function(CropPhotoState) _then;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedRatio = null,}) {
  return _then(_self.copyWith(
selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CropPhotoState].
extension CropPhotoStatePatterns on CropPhotoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String selectedRatio)?  initial,TResult Function( String selectedRatio)?  loading,TResult Function( String selectedRatio,  String generatedImageUrl)?  success,TResult Function( String selectedRatio,  String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.selectedRatio);case _Loading() when loading != null:
return loading(_that.selectedRatio);case _Success() when success != null:
return success(_that.selectedRatio,_that.generatedImageUrl);case _Error() when error != null:
return error(_that.selectedRatio,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String selectedRatio)  initial,required TResult Function( String selectedRatio)  loading,required TResult Function( String selectedRatio,  String generatedImageUrl)  success,required TResult Function( String selectedRatio,  String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.selectedRatio);case _Loading():
return loading(_that.selectedRatio);case _Success():
return success(_that.selectedRatio,_that.generatedImageUrl);case _Error():
return error(_that.selectedRatio,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String selectedRatio)?  initial,TResult? Function( String selectedRatio)?  loading,TResult? Function( String selectedRatio,  String generatedImageUrl)?  success,TResult? Function( String selectedRatio,  String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.selectedRatio);case _Loading() when loading != null:
return loading(_that.selectedRatio);case _Success() when success != null:
return success(_that.selectedRatio,_that.generatedImageUrl);case _Error() when error != null:
return error(_that.selectedRatio,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements CropPhotoState {
  const _Initial({required this.selectedRatio});
  

@override final  String selectedRatio;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio));
}


@override
int get hashCode => Object.hash(runtimeType,selectedRatio);

@override
String toString() {
  return 'CropPhotoState.initial(selectedRatio: $selectedRatio)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $CropPhotoStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String selectedRatio
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedRatio = null,}) {
  return _then(_Initial(
selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Loading implements CropPhotoState {
  const _Loading({required this.selectedRatio});
  

@override final  String selectedRatio;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio));
}


@override
int get hashCode => Object.hash(runtimeType,selectedRatio);

@override
String toString() {
  return 'CropPhotoState.loading(selectedRatio: $selectedRatio)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $CropPhotoStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@override @useResult
$Res call({
 String selectedRatio
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedRatio = null,}) {
  return _then(_Loading(
selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Success implements CropPhotoState {
  const _Success({required this.selectedRatio, required this.generatedImageUrl});
  

@override final  String selectedRatio;
 final  String generatedImageUrl;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio)&&(identical(other.generatedImageUrl, generatedImageUrl) || other.generatedImageUrl == generatedImageUrl));
}


@override
int get hashCode => Object.hash(runtimeType,selectedRatio,generatedImageUrl);

@override
String toString() {
  return 'CropPhotoState.success(selectedRatio: $selectedRatio, generatedImageUrl: $generatedImageUrl)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $CropPhotoStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@override @useResult
$Res call({
 String selectedRatio, String generatedImageUrl
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedRatio = null,Object? generatedImageUrl = null,}) {
  return _then(_Success(
selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,generatedImageUrl: null == generatedImageUrl ? _self.generatedImageUrl : generatedImageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Error implements CropPhotoState {
  const _Error({required this.selectedRatio, required this.message});
  

@override final  String selectedRatio;
 final  String message;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.selectedRatio, selectedRatio) || other.selectedRatio == selectedRatio)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,selectedRatio,message);

@override
String toString() {
  return 'CropPhotoState.error(selectedRatio: $selectedRatio, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $CropPhotoStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@override @useResult
$Res call({
 String selectedRatio, String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of CropPhotoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedRatio = null,Object? message = null,}) {
  return _then(_Error(
selectedRatio: null == selectedRatio ? _self.selectedRatio : selectedRatio // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
