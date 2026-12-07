import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/data/repos/cart_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {

  CartBloc(this._repo) : super(const CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }
  final CartRepo _repo;

  FutureOr<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) {
    emit(const CartLoading());
    _emitCartLoaded(emit);
  }

  FutureOr<void> _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    await _repo.addToCart(event.item);
    _emitCartLoaded(emit);
  }

  FutureOr<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    await _repo.removeFromCart(event.id);
    _emitCartLoaded(emit);
  }

  FutureOr<void> _onUpdateQuantity(
    UpdateQuantity event,
    Emitter<CartState> emit,
  ) async {
    await _repo.updateQuantity(event.id, event.quantity);
    _emitCartLoaded(emit);
  }

  FutureOr<void> _onClearCart(ClearCart event, Emitter<CartState> emit) async {
    await _repo.clearCart();
    _emitCartLoaded(emit);
  }

  void _emitCartLoaded(Emitter<CartState> emit) {
    final items = _repo.getCartItems();
    emit(CartLoaded(
      items: items,
      totalPrice: _repo.getTotalPrice(),
      count: _repo.getCartCount(),
    ));
  }
}
