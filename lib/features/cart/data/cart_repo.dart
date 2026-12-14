import 'package:flutter/cupertino.dart';
import 'package:my_project/core/Utils/pref_helper.dart';
import 'package:my_project/core/demo/demo_data.dart';
import 'package:my_project/core/services/api_error.dart';
import 'package:my_project/core/services/api_service.dart';
import 'package:my_project/features/cart/data/cart_model.dart';

class CartRepo {
  final ApiService apiService = ApiService.api;

  Future<bool> _isDemo() async =>
      await PrefHelper.getToken() == DemoData.demoToken;

  Future<void> addToCart(CartRequestModel cartData) async {
    if (await _isDemo()) {
      DemoData.addToCart(cartData);
      return;
    }
    try {
      final res = await apiService.post('/cart/add', cartData.toJson());
      if (res['code'] == 200 && res['data'] == null) {
        throw ApiError(message: res['message']);
      }
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  Future<GetCartResponse?> getCartData() async {
    if (await _isDemo()) return DemoData.cart();
    try {
      final res = await apiService.get('/cart');
      if (res is ApiError) {
        throw ApiError(message: res.message);
      }
      return GetCartResponse.fromJson(res);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  Future<void> removeCartitem(int id) async {
    if (await _isDemo()) {
      DemoData.removeFromCart(id);
      return;
    }
    try {
      final res = await apiService.delete('/cart/remove/$id', {});
      if (res['code'] == 200 && res['data'] == null) {
        throw ApiError(message: res['message']);
      }
    } catch (e) {
      throw ApiError(message: 'Remove item from cart');
    }
  }
}
