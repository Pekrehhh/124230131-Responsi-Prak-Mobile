import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductService {
  static const String _endpoint = 'https://fakestoreapi.com/products';

  static Future<List<ProductModel>> fetchProduct() async {
    try {
      final uri = Uri.parse(_endpoint);
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(response.body);
        return list.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil data Product. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan atau API: $e');
    }
  }
}
