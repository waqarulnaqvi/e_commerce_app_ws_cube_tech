import 'package:e_commerce_app/data/remote/repository/cart_repo.dart';
import 'package:e_commerce_app/ui/my_cart/bloc/cart_event.dart';
import 'package:e_commerce_app/ui/my_cart/bloc/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartRepository cartRepository;

  CartBloc({required this.cartRepository}) : super(CartInitialState()) {
    on<AddCartEvent>(_addCartEvent);
    on<FetchAllCartEvent>(_fetchAllCartEvent);
    on<DeleteCartEvent>(_deleteCartEvent);
    on<DecrementQuantityEvent>(_decrementQuantityEvent);
    on<CreateOrderEvent>(_createOrderEvent);
  }

  Future<void> _addCartEvent(
      AddCartEvent event, Emitter<CartState> emit) async {
    try {
      emit(CartLoadingState());
      final res = await cartRepository.addToCart(
          productId: event.productId, quantity: event.quantity);
      if (res['status'] == "true" || res['status']) {
        emit(AddToCartSuccessState());
      } else {
        emit(
            CartErrorState(message: res['message'] ?? 'Failed to add to cart'));
      }
    } catch (e) {
      emit(CartErrorState(message: e.toString()));
    }
  }

  Future<void> _fetchAllCartEvent(
      FetchAllCartEvent event, Emitter<CartState> emit) async {
    try {
      emit(CartLoadingState());
      final res = await cartRepository.fetchAllCartItems();
      if (res.status || res.status == "true") {
        double totalValue = res.data.fold(0.0, (sum, item) => sum + (double.parse(item.price) * item.quantity));

        emit(CartLoadedState(cartItems: res.data,totalValue: totalValue));
      } else {
        emit(CartErrorState(message: res.message));
      }
    } catch (e) {
      emit(CartErrorState(message: e.toString()));
    }
  }

  Future<void> _deleteCartEvent(
      DeleteCartEvent event, Emitter<CartState> emit) async {
    try {
      final res = await cartRepository.deleteFromCart(cartId: event.cartId);
      if (res["status"] || res["status"] == "true") {
        emit(DeleteCartState());
      } else {
        emit(CartErrorState(message: res["message"]));
      }
    } catch (e) {
      emit(CartErrorState(message: e.toString()));
    }
  }

  Future<void> _createOrderEvent(
      CreateOrderEvent event, Emitter<CartState> emit) async {
    try {
      emit(CartLoadingState());
      final res = await cartRepository.createOrder(
          userId: event.userId,
          productId: event.productId,
          status: event.status);
      if (res["status"] || res["status"] == "true") {
        emit(CreateOrderState());
      } else {
        emit(CartErrorState(message: res["message"]));
      }
    } catch (e) {
      emit(CartErrorState(message: e.toString()));
    }
  }


  Future<void> _decrementQuantityEvent(
      DecrementQuantityEvent event, Emitter<CartState> emit) async {
    try {
      emit(CartLoadingState());
      final res = await cartRepository.createOrder(
          userId: event.userId,
          productId: event.productId,
          status: 1);
      if (res["status"] || res["status"] == "true") {
        emit(DecrementQuantityState());
      } else {
        emit(CartErrorState(message: res["message"]));
      }
    } catch (e) {
      emit(CartErrorState(message: e.toString()));
    }
  }
}
