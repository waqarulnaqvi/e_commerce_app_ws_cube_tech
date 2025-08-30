import 'dart:convert';
import 'dart:io';
import 'package:e_commerce_app/data/remote/helper/app_exception.dart';
import 'package:e_commerce_app/utils/constants/app_constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiHelper {
  ApiHelper._private();

  static final ApiHelper _instance = ApiHelper._private();

  factory ApiHelper() {
    return _instance;
  }

  ///get
  Future<dynamic> getRequest(
      {required String url,
      Map<String, dynamic>? body,
      Map<String, String>? headers,
      bool isAuth = false}) async {
    try {
      if (!isAuth) {
        headers ??= {};
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String token = prefs.getString(AppConstants.prefUserToken) ?? "";
        headers['Authorization'] = "Bearer $token";
      }
      final http.Response response =
          await http.get(Uri.parse(url), headers: headers);
      return handleResponse(response);
    } on SocketException {
      throw (NetworkException(message: "No Internet connection"));
    } catch (e) {
      throw (ServerException(message: "Server error"));
    }
  }

  ///post
  Future<dynamic> postRequest(
      {required String url,
      Map<String, dynamic>? body,
      Map<String, String>? headers,
      bool isAuth = false}) async {
    try {
      if (!isAuth) {
        headers ??= {};
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String token = prefs.getString(AppConstants.prefUserToken) ?? "";
        headers['Authorization'] = "Bearer $token";
      }
      final http.Response response = await http.post(Uri.parse(url),
          headers: headers, body: jsonEncode(body));

      // print("Response ${response.body}");
      return handleResponse(response);
    } on SocketException {
      throw (NetworkException(message: "No Internet connection"));
    } catch (e) {
      throw (ServerException(message: "Server error"));
    }
  }

  dynamic handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);
      case 400:
        throw InvalidInputException(message: "Invalid input");
      case 401:
        throw UnauthorizedException(message: "Unauthorized access");
      case 404:
        throw NetworkException(message: "Not Connected");
      case 500:
        throw ServerException(message: "Server error");
      default:
        throw AppException(
            title: "Unknown Exception", message: "Something went wrong");
    }
  }
}
