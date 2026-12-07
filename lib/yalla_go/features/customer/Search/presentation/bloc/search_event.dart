import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_event.freezed.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.searchProducts(String query) = SearchProducts;
  const factory SearchEvent.searchProductsByCategory(String categoryId) =
      SearchProductsByCategory;
}
