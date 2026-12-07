import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/entities/favourite_entity.dart';

part 'favourites_event.freezed.dart';

@freezed
class FavouritesEvent with _$FavouritesEvent {
  const factory FavouritesEvent.loadFavourites() = LoadFavourites;

  const factory FavouritesEvent.toggleFavourite(FavouriteEntity product) =
      ToggleFavourite;
}
