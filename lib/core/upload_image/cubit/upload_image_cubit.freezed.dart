// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_image_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UploadImageState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadImageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadImageState()';
}


}

/// @nodoc
class $UploadImageStateCopyWith<$Res>  {
$UploadImageStateCopyWith(UploadImageState _, $Res Function(UploadImageState) __);
}


/// Adds pattern-matching-related methods to [UploadImageState].
extension UploadImageStatePatterns on UploadImageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _LoadingList value)?  loadingList,TResult Function( _Success value)?  success,TResult Function( _RemoveImageState value)?  removeImage,TResult Function( _ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _LoadingList() when loadingList != null:
return loadingList(_that);case _Success() when success != null:
return success(_that);case _RemoveImageState() when removeImage != null:
return removeImage(_that);case _ErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _LoadingList value)  loadingList,required TResult Function( _Success value)  success,required TResult Function( _RemoveImageState value)  removeImage,required TResult Function( _ErrorState value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _LoadingList():
return loadingList(_that);case _Success():
return success(_that);case _RemoveImageState():
return removeImage(_that);case _ErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _LoadingList value)?  loadingList,TResult? Function( _Success value)?  success,TResult? Function( _RemoveImageState value)?  removeImage,TResult? Function( _ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _LoadingList() when loadingList != null:
return loadingList(_that);case _Success() when success != null:
return success(_that);case _RemoveImageState() when removeImage != null:
return removeImage(_that);case _ErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( int index)?  loadingList,TResult Function()?  success,TResult Function( String imageUrl)?  removeImage,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _LoadingList() when loadingList != null:
return loadingList(_that.index);case _Success() when success != null:
return success();case _RemoveImageState() when removeImage != null:
return removeImage(_that.imageUrl);case _ErrorState() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( int index)  loadingList,required TResult Function()  success,required TResult Function( String imageUrl)  removeImage,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _LoadingList():
return loadingList(_that.index);case _Success():
return success();case _RemoveImageState():
return removeImage(_that.imageUrl);case _ErrorState():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( int index)?  loadingList,TResult? Function()?  success,TResult? Function( String imageUrl)?  removeImage,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _LoadingList() when loadingList != null:
return loadingList(_that.index);case _Success() when success != null:
return success();case _RemoveImageState() when removeImage != null:
return removeImage(_that.imageUrl);case _ErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements UploadImageState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadImageState.initial()';
}


}




/// @nodoc


class _Loading implements UploadImageState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadImageState.loading()';
}


}




/// @nodoc


class _LoadingList implements UploadImageState {
  const _LoadingList(this.index);
  

 final  int index;

/// Create a copy of UploadImageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingListCopyWith<_LoadingList> get copyWith => __$LoadingListCopyWithImpl<_LoadingList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingList&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'UploadImageState.loadingList(index: $index)';
}


}

/// @nodoc
abstract mixin class _$LoadingListCopyWith<$Res> implements $UploadImageStateCopyWith<$Res> {
  factory _$LoadingListCopyWith(_LoadingList value, $Res Function(_LoadingList) _then) = __$LoadingListCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$LoadingListCopyWithImpl<$Res>
    implements _$LoadingListCopyWith<$Res> {
  __$LoadingListCopyWithImpl(this._self, this._then);

  final _LoadingList _self;
  final $Res Function(_LoadingList) _then;

/// Create a copy of UploadImageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_LoadingList(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Success implements UploadImageState {
  const _Success();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadImageState.success()';
}


}




/// @nodoc


class _RemoveImageState implements UploadImageState {
  const _RemoveImageState({required this.imageUrl});
  

 final  String imageUrl;

/// Create a copy of UploadImageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveImageStateCopyWith<_RemoveImageState> get copyWith => __$RemoveImageStateCopyWithImpl<_RemoveImageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveImageState&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode => Object.hash(runtimeType,imageUrl);

@override
String toString() {
  return 'UploadImageState.removeImage(imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$RemoveImageStateCopyWith<$Res> implements $UploadImageStateCopyWith<$Res> {
  factory _$RemoveImageStateCopyWith(_RemoveImageState value, $Res Function(_RemoveImageState) _then) = __$RemoveImageStateCopyWithImpl;
@useResult
$Res call({
 String imageUrl
});




}
/// @nodoc
class __$RemoveImageStateCopyWithImpl<$Res>
    implements _$RemoveImageStateCopyWith<$Res> {
  __$RemoveImageStateCopyWithImpl(this._self, this._then);

  final _RemoveImageState _self;
  final $Res Function(_RemoveImageState) _then;

/// Create a copy of UploadImageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageUrl = null,}) {
  return _then(_RemoveImageState(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ErrorState implements UploadImageState {
  const _ErrorState({required this.message});
  

 final  String message;

/// Create a copy of UploadImageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorStateCopyWith<_ErrorState> get copyWith => __$ErrorStateCopyWithImpl<_ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UploadImageState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorStateCopyWith<$Res> implements $UploadImageStateCopyWith<$Res> {
  factory _$ErrorStateCopyWith(_ErrorState value, $Res Function(_ErrorState) _then) = __$ErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorStateCopyWithImpl<$Res>
    implements _$ErrorStateCopyWith<$Res> {
  __$ErrorStateCopyWithImpl(this._self, this._then);

  final _ErrorState _self;
  final $Res Function(_ErrorState) _then;

/// Create a copy of UploadImageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ErrorState(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
