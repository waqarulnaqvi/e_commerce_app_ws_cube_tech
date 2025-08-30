import 'package:e_commerce_app/data/remote/models/cart_model.dart';

sealed class CartState {
  const CartState();
}

class CartInitialState extends CartState {
  const CartInitialState();
}

class CartLoadedState extends CartState {
  List<CartItem> cartItems = [];
  final double totalValue;
  CartLoadedState({
    required this.cartItems,
    required this.totalValue
  });
}

class CartLoadingState extends CartState {
  const CartLoadingState();
}


class DeleteCartState extends CartState{
  const DeleteCartState();
}

class CreateOrderState extends CartState{
  const CreateOrderState();
}

class CartErrorState extends CartState {
  final String message;

  const CartErrorState({
    required this.message,
  });
}

class AddToCartSuccessState extends CartState {
  const AddToCartSuccessState();
}

class DecrementQuantityState extends CartState{
  const DecrementQuantityState();
}