// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent()';
}


}

/// @nodoc
class $SearchEventCopyWith<$Res>  {
$SearchEventCopyWith(SearchEvent _, $Res Function(SearchEvent) __);
}


/// Adds pattern-matching-related methods to [SearchEvent].
extension SearchEventPatterns on SearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchProducts value)?  searchProducts,TResult Function( SearchProductsByCategory value)?  searchProductsByCategory,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchProducts() when searchProducts != null:
return searchProducts(_that);case SearchProductsByCategory() when searchProductsByCategory != null:
return searchProductsByCategory(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchProducts value)  searchProducts,required TResult Function( SearchProductsByCategory value)  searchProductsByCategory,}){
final _that = this;
switch (_that) {
case SearchProducts():
return searchProducts(_that);case SearchProductsByCategory():
return searchProductsByCategory(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchProducts value)?  searchProducts,TResult? Function( SearchProductsByCategory value)?  searchProductsByCategory,}){
final _that = this;
switch (_that) {
case SearchProducts() when searchProducts != null:
return searchProducts(_that);case SearchProductsByCategory() when searchProductsByCategory != null:
return searchProductsByCategory(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query)?  searchProducts,TResult Function( String categoryId)?  searchProductsByCategory,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchProducts() when searchProducts != null:
return searchProducts(_that.query);case SearchProductsByCategory() when searchProductsByCategory != null:
return searchProductsByCategory(_that.categoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query)  searchProducts,required TResult Function( String categoryId)  searchProductsByCategory,}) {final _that = this;
switch (_that) {
case SearchProducts():
return searchProducts(_that.query);case SearchProductsByCategory():
return searchProductsByCategory(_that.categoryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query)?  searchProducts,TResult? Function( String categoryId)?  searchProductsByCategory,}) {final _that = this;
switch (_that) {
case SearchProducts() when searchProducts != null:
return searchProducts(_that.query);case SearchProductsByCategory() when searchProductsByCategory != null:
return searchProductsByCategory(_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc


class SearchProducts implements SearchEvent {
  const SearchProducts(this.query);
  

 final  String query;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchProductsCopyWith<SearchProducts> get copyWith => _$SearchProductsCopyWithImpl<SearchProducts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchProducts&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'SearchEvent.searchProducts(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchProductsCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory $SearchProductsCopyWith(SearchProducts value, $Res Function(SearchProducts) _then) = _$SearchProductsCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchProductsCopyWithImpl<$Res>
    implements $SearchProductsCopyWith<$Res> {
  _$SearchProductsCopyWithImpl(this._self, this._then);

  final SearchProducts _self;
  final $Res Function(SearchProducts) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchProducts(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SearchProductsByCategory implements SearchEvent {
  const SearchProductsByCategory(this.categoryId);
  

 final  String categoryId;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchProductsByCategoryCopyWith<SearchProductsByCategory> get copyWith => _$SearchProductsByCategoryCopyWithImpl<SearchProductsByCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchProductsByCategory&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId);

@override
String toString() {
  return 'SearchEvent.searchProductsByCategory(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $SearchProductsByCategoryCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory $SearchProductsByCategoryCopyWith(SearchProductsByCategory value, $Res Function(SearchProductsByCategory) _then) = _$SearchProductsByCategoryCopyWithImpl;
@useResult
$Res call({
 String categoryId
});




}
/// @nodoc
class _$SearchProductsByCategoryCopyWithImpl<$Res>
    implements $SearchProductsByCategoryCopyWith<$Res> {
  _$SearchProductsByCategoryCopyWithImpl(this._self, this._then);

  final SearchProductsByCategory _self;
  final $Res Function(SearchProductsByCategory) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = null,}) {
  return _then(SearchProductsByCategory(
null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
