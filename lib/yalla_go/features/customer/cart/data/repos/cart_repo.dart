import 'package:yalla_go_app/yalla_go/features/customer/cart/data/datasource/cart_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/domain/entities/cart_item_entity.dart';

class CartRepo {

  CartRepo(this._dataSource);
  final CartDataSource _dataSource;

  List<CartItemEntity> getCartItems() => _dataSource.getCartItems();

  Future<void> addToCart(CartItemEntity item) => _dataSource.addToCart(item);

  Future<void> removeFromCart(String id) => _dataSource.removeFromCart(id);

  Future<void> updateQuantity(String id, int quantity) =>
      _dataSource.updateQuantity(id, quantity);

  Future<void> clearCart() => _dataSource.clearCart();

  double getTotalPrice() => _dataSource.getTotalPrice();

  int getCartCount() => _dataSource.getCartCount();
}
