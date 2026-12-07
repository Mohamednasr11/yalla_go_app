import 'package:yalla_go_app/yalla_go/features/customer/cart/domain/entities/cart_item_entity.dart';

abstract class CartState {
  const CartState();
}

class CartInitial extends CartState {
  const CartInitial();
}

class CartLoading extends CartState {
  const CartLoading();
}

class CartLoaded extends CartState {

  const CartLoaded({
    required this.items,
    required this.totalPrice,
    required this.count,
  });
  final List<CartItemEntity> items;
  final double totalPrice;
  final int count;
}

class CartError extends CartState {
  const CartError(this.message);
  final String message;
}
