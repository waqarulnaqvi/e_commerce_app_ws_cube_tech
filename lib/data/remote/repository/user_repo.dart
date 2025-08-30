import 'package:e_commerce_app/data/remote/helper/api_helper.dart';

import '../../../utils/constants/app_urls.dart';

class UserRepository {
  ApiHelper apiHelper;

  UserRepository({required this.apiHelper});

  Future<dynamic> loginUser({required String email, required String pass}) async {
    try {
      dynamic res = await apiHelper.postRequest(
          url: AppUrls.login,
          isAuth: true,
          body: {"email": email, "password": pass});
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> signUpUser(
      {required String name,
      required String mobileNo,
      required String email,
      required String pass}) async {
    try {
      dynamic res = await apiHelper.postRequest(
          url: AppUrls.signUp,
          isAuth: true,
          body: {
            "name": name,
            "email": email,
            "mobile_number": mobileNo,
            "password": pass
          });
      return res;
    } catch (e) {
      rethrow;
    }
  }
}
