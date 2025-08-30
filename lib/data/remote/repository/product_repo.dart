import 'package:e_commerce_app/data/remote/helper/api_helper.dart';
import 'package:e_commerce_app/data/remote/models/product_model.dart';
import 'package:e_commerce_app/utils/constants/app_urls.dart';

class ProductRepository {
  ApiHelper apiHelper;
  ProductRepository({required this.apiHelper});

  Future<ProductDataModel> getAllProducts() async{
    try {
      dynamic res = await apiHelper.postRequest(url: AppUrls.getProducts);
      return ProductDataModel.fromJson(res);
    } catch (e) {
      rethrow;
    }
  }

}