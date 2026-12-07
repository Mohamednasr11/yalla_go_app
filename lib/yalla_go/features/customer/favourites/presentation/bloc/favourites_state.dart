import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/entities/favourite_entity.dart';

part 'favourites_state.freezed.dart';

@freezed
class FavouritesState with _$FavouritesState {
  const factory FavouritesState.initial() = _Initial;
  const factory FavouritesState.loading() = _Loading;
  const factory FavouritesState.success({
    required List<FavouriteEntity> favourites,
    required int count,
  }) = _Success;
  const factory FavouritesState.error(String message) = _Error;
}
