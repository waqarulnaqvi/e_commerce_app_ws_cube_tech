import 'package:e_commerce_app/data/remote/helper/api_helper.dart';
import 'package:e_commerce_app/utils/constants/app_urls.dart';
import '../models/cart_model.dart';

class CartRepository {
  ApiHelper apiHelper;

  CartRepository({
    required this.apiHelper,
  });

  Future<dynamic> addToCart(
      {required int productId, required int quantity}) async {
    try {
      return await apiHelper.postRequest(
        url: AppUrls.addToCart,
        body: {
          "product_id": productId, // Example product ID
          "quantity": quantity, // Example quantity
        },
      );
    } catch (e) {
      rethrow;
      // Handle error
    }
  }

  Future<CartResponseModel> fetchAllCartItems() async {
    try {
      dynamic response = await apiHelper.getRequest(url: AppUrls.viewCart);
      return cartResponseFromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> decrementFromCart(
      {required int userId,
      required int productId,
      required int quantity}) async {
    try {
      return await apiHelper.postRequest(url: AppUrls.decrementQuantity, body: {
        // "user_id": userId,
        "product_id": productId,
        "quantity": quantity});
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> createOrder(
      {required int userId,
      required int productId,
      required int status}) async {
    try {
      return await apiHelper.postRequest(
          url: AppUrls.createOrder,
          body: {
            // "user_id": userId,
            "product_id": productId, "status": status});
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> deleteFromCart({required int cartId}) async {
    try {
      return await apiHelper
          .postRequest(url: AppUrls.deleteFromCart, body: {"cart_id": cartId});
    } catch (e) {
      rethrow;
    }
  }

}
