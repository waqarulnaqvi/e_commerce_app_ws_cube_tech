
sealed class CartEvent {
  const CartEvent();
}

class AddCartEvent extends CartEvent {
  final int productId;
  final int quantity;

  AddCartEvent({
    required this.productId,
    required this.quantity,
  });
}

class FetchAllCartEvent extends CartEvent {
  const FetchAllCartEvent();
}

class DeleteCartEvent extends CartEvent {
  final int cartId;

  DeleteCartEvent({required this.cartId});
}

class DecrementQuantityEvent extends CartEvent {
  final int userId;
  final int productId;
  final int quantity;

  DecrementQuantityEvent(
      {required this.userId, required this.productId, required this.quantity});
}

class CreateOrderEvent extends CartEvent {
  final int userId;
  final int productId;
  final int status;

  CreateOrderEvent(
      {required this.userId, required this.productId, required this.status});
}
