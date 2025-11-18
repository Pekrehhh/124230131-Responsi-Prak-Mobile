import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

class CartService {
  static const String _cartKey = 'cartProductObjects'; 

  Future<List<ProductModel>> getCartList() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStrings = prefs.getStringList(_cartKey) ?? [];

    return jsonStrings.map((jsonString) {
      final jsonMap = json.decode(jsonString);
      return ProductModel.fromJson(jsonMap);
    }).toList();
  }

  Future<bool> toggleCart(ProductModel Product) async {
    final prefs = await SharedPreferences.getInstance();
    List<ProductModel> currentCart = await getCartList();
    bool isAdding;

    final index = currentCart.indexWhere((fav) => fav.malId == Product.malId);

    if (index != -1) {
      currentCart.removeAt(index);
      isAdding = false;
    } else {
      currentCart.add(Product);
      isAdding = true;
    }

    final jsonStrings = currentCart.map((a) => json.encode(a.toJson())).toList();

    await prefs.setStringList(_cartKey, jsonStrings);
    return isAdding;
  }
  
  Future<bool> isCart(int ProductId) async {
    final currentCart = await getCartList();
    return currentCart.any((Product) => Product.malId == ProductId);
  }
}