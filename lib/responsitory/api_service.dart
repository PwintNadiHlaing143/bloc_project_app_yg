import 'package:bloc_eg/model/login_model.dart';
import 'package:bloc_eg/model/product_model.dart';
import 'package:bloc_eg/model/user_model.dart';
import 'package:bloc_eg/util/share_data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiService {
  final String userRoute = 'users';
  final String productRoute = 'auth/products';

  Dio dio = Dio()
    ..options.baseUrl = 'https://dummyjson.com/'
    ..options.connectTimeout = const Duration(seconds: 5)
    ..options.receiveTimeout = const Duration(seconds: 5);
  //login
  Future<LoginModel?> login(String username, String password) async {
    try {
      final response = await dio.post(
        'auth/login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        return LoginModel.fromJson(response.data);
      } else {
        debugPrint("Login failed: ${response.statusCode}");
        return null;
      }
    } on DioException catch (e) {
      debugPrint('Login error: ${e.response?.data ?? e.message}');
      return null;
    }
  }

  //user
  Future<List<UserModel>> fetchUserList() async {
    try {
      final response = await dio.get(userRoute);
      final users = (response.data['users'] as List<dynamic>? ?? [])
          .map((e) => UserModel.fromJson(e))
          .toList();
      return users;
    } catch (e) {
      debugPrint('Error fetching users: $e');
      return [];
    }
  }

  //getallproduct
  Future<List<ProductModel>> getAllProducts() async {
    try {
      dio.options.headers = {'Authorization': ShareData.accessToken};
      final response = await dio.get(productRoute);
      final products = (response.data['products'] as List<dynamic>? ?? [])
          .map((e) => ProductModel.fromJson(e))
          .toList();
      return products;
    } catch (e) {
      debugPrint('Error fetching products: $e');
      return [];
    }
  }

  Future<List<String>> getAllCategories() async {
    try {
      final products = await getAllProducts();
      final Set<String> categories = {'All'};
      for (var product in products) {
        if (product.category != null && product.category!.isNotEmpty) {
          categories.add(product.category!);
        }
      }
      return categories.toList();
    } catch (e) {
      debugPrint('Error fetching brands: $e');
      return ['All'];
    }
  }
}
