import 'package:yalla_go_app/yalla_go/features/customer/cart/domain/entities/cart_item_entity.dart';

abstract class CartEvent {
  const CartEvent();
}

class LoadCart extends CartEvent {
  const LoadCart();
}

class AddToCart extends CartEvent {
  const AddToCart(this.item);
  final CartItemEntity item;
}

class RemoveFromCart extends CartEvent {
  const RemoveFromCart(this.id);
  final String id;
}

class UpdateQuantity extends CartEvent {
  const UpdateQuantity(this.id, this.quantity);
  final String id;
  final int quantity;
}

class ClearCart extends CartEvent {
  const ClearCart();
}
