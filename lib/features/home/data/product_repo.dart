import 'package:my_project/core/Utils/pref_helper.dart';
import 'package:my_project/core/demo/demo_data.dart';
import 'package:my_project/core/services/api_service.dart';
import 'package:my_project/features/home/data/models/category_model.dart';
import 'package:my_project/features/home/data/models/product_model.dart';
import 'package:my_project/features/home/data/models/topping_model.dart';

class ProductRepo {
  // Demo account (or an unreachable API) uses the sample data in DemoData.
  final ApiService apiService = ApiService.api;
  //get products
  Future<List<ProductModel?>> getProducts() async {
    if (await PrefHelper.getToken() == DemoData.demoToken) return DemoData.products;
    try {
      final response = await apiService.get('/products');
      return (response["data"] as List)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print(e.toString());
      return DemoData.products;
    }
  }
  //get topping

  Future<List<ToppingModel>> getToppings() async {
    if (await PrefHelper.getToken() == DemoData.demoToken) return DemoData.toppings;
    try {
      final response = await apiService.get('/toppings');
      return (response["data"] as List)
          .map((e) => ToppingModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print(e.toString());
      return DemoData.toppings;
    }
  }

  Future<List<ToppingModel>> getOptions() async {
    if (await PrefHelper.getToken() == DemoData.demoToken) return DemoData.sideOptions;
    try {
      final response = await apiService.get('/side-options');
      return (response["data"] as List)
          .map((e) => ToppingModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print(e.toString());
      return DemoData.sideOptions;
    }
  }

  //search
  Future<List<ProductModel>> searchProducts(String name) async {
    if (await PrefHelper.getToken() == DemoData.demoToken) return DemoData.search(name);
    try {
      final res = await apiService.get('products', param: {'name': name});
      return (res['data'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      print(e.toString());
      return DemoData.search(name);
    }
  }

  //category
  Future<List<CategoryModel>> getCategories() async {
    final response = await apiService.get("categories");

    final List data = response.data['data'];

    return data.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
