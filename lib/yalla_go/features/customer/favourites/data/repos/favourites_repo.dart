import 'package:yalla_go_app/yalla_go/features/customer/favourites/data/datasource/favourites_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/entities/favourite_entity.dart';

class FavouritesRepo {

  FavouritesRepo(this._dataSource);
  final FavouritesDataSource _dataSource;

  List<FavouriteEntity> getFavourites() {
    return _dataSource.getFavourites();
  }

  Future<void> addFavourite(FavouriteEntity product) async {
    await _dataSource.addFavourite(product);
  }

  Future<void> removeFavourite(String id) async {
    await _dataSource.removeFavourite(id);
  }

  bool isFavourite(String id) {
    return _dataSource.isFavourite(id);
  }

  int getCount() {
    return _dataSource.getCount();
  }
}
