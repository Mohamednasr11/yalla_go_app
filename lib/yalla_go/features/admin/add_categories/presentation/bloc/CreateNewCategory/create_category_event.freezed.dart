// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_category_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateCategoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCategoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateCategoryEvent()';
}


}

/// @nodoc
class $CreateCategoryEventCopyWith<$Res>  {
$CreateCategoryEventCopyWith(CreateCategoryEvent _, $Res Function(CreateCategoryEvent) __);
}


/// Adds pattern-matching-related methods to [CreateCategoryEvent].
extension CreateCategoryEventPatterns on CreateCategoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( CreateNewCategory value)?  createCategory,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case CreateNewCategory() when createCategory != null:
return createCategory(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( CreateNewCategory value)  createCategory,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case CreateNewCategory():
return createCategory(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( CreateNewCategory value)?  createCategory,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case CreateNewCategory() when createCategory != null:
return createCategory(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( CreateCategoriesRequestBody body)?  createCategory,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case CreateNewCategory() when createCategory != null:
return createCategory(_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( CreateCategoriesRequestBody body)  createCategory,}) {final _that = this;
switch (_that) {
case _Started():
return started();case CreateNewCategory():
return createCategory(_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( CreateCategoriesRequestBody body)?  createCategory,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case CreateNewCategory() when createCategory != null:
return createCategory(_that.body);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements CreateCategoryEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateCategoryEvent.started()';
}


}




/// @nodoc


class CreateNewCategory implements CreateCategoryEvent {
  const CreateNewCategory({required this.body});
  

 final  CreateCategoriesRequestBody body;

/// Create a copy of CreateCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNewCategoryCopyWith<CreateNewCategory> get copyWith => _$CreateNewCategoryCopyWithImpl<CreateNewCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewCategory&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,body);

@override
String toString() {
  return 'CreateCategoryEvent.createCategory(body: $body)';
}


}

/// @nodoc
abstract mixin class $CreateNewCategoryCopyWith<$Res> implements $CreateCategoryEventCopyWith<$Res> {
  factory $CreateNewCategoryCopyWith(CreateNewCategory value, $Res Function(CreateNewCategory) _then) = _$CreateNewCategoryCopyWithImpl;
@useResult
$Res call({
 CreateCategoriesRequestBody body
});




}
/// @nodoc
class _$CreateNewCategoryCopyWithImpl<$Res>
    implements $CreateNewCategoryCopyWith<$Res> {
  _$CreateNewCategoryCopyWithImpl(this._self, this._then);

  final CreateNewCategory _self;
  final $Res Function(CreateNewCategory) _then;

/// Create a copy of CreateCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? body = null,}) {
  return _then(CreateNewCategory(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CreateCategoriesRequestBody,
  ));
}


}

// dart format on
