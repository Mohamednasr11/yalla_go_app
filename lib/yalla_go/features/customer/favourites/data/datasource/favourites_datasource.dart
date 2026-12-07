import 'package:hive_ce/hive.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/entities/favourite_entity.dart';

class FavouritesDataSource {
  final Box<FavouriteEntity> _box = Hive.box<FavouriteEntity>('favourites');

  List<FavouriteEntity> getFavourites() {
    return _box.values.toList();
  }

  Future<void> addFavourite(FavouriteEntity product) async {
    await _box.put(product.id, product);
  }

  Future<void> removeFavourite(String id) async {
    await _box.delete(id);
  }

  bool isFavourite(String id) {
    return _box.containsKey(id);
  }

  int getCount() {
    return _box.length;
  }
}
