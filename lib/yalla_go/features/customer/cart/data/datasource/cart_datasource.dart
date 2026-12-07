import 'package:hive_ce/hive.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/domain/entities/cart_item_entity.dart';

class CartDataSource {
  final Box<CartItemEntity> _box = Hive.box<CartItemEntity>('cart');

  List<CartItemEntity> getCartItems() {
    return _box.values.toList();
  }

  Future<void> addToCart(CartItemEntity item) async {
    if (_box.containsKey(item.id)) {
      final existingItem = _box.get(item.id);
      if (existingItem != null) {
        existingItem.quantity += item.quantity;
        await existingItem.save();
      }
    } else {
      await _box.put(item.id, item);
    }
  }

  Future<void> removeFromCart(String id) async {
    await _box.delete(id);
  }

  Future<void> updateQuantity(String id, int quantity) async {
    final item = _box.get(id);
    if (item != null) {
      item.quantity = quantity;
      await item.save();
    }
  }

  Future<void> clearCart() async {
    await _box.clear();
  }

  double getTotalPrice() {
    double total = 0;
    for (final item in _box.values) {
      total += item.price * item.quantity;
    }
    return total;
  }

  int getCartCount() {
    return _box.length;
  }
}
