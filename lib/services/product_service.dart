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
        final decoded = jsonDecode(response.body);

        if (decoded is! List) {
          throw Exception('Format API tidak sesuai. Diharapkan List tetapi diterima: ${decoded.runtimeType}');
        }

        final List<dynamic> list = decoded;
        if (list.isEmpty) return <ProductModel>[];

        // Print a short preview of the first item to help debugging
        try {
          final firstPreview = list.first.toString();
          final preview = firstPreview.length > 200 ? '${firstPreview.substring(0, 200)}...' : firstPreview;
          print('ProductService: fetched ${list.length} items. First item preview: $preview');
        } catch (_) {}

        final List<ProductModel> results = [];
        for (var i = 0; i < list.length; i++) {
          final item = list[i];
          try {
            if (item is Map<String, dynamic>) {
              results.add(ProductModel.fromJson(item));
            } else if (item is Map) {
              results.add(ProductModel.fromJson(Map<String, dynamic>.from(item)));
            } else {
              print('ProductService: skipping item $i - unexpected type ${item.runtimeType}');
            }
          } catch (e) {
            print('ProductService: failed to parse item $i -> $e\n$item');
            // Skip this item and continue parsing the rest
            continue;
          }
        }

        if (results.isEmpty) {
          throw Exception('Gagal memetakan data product. Semua item gagal di-parse. Sample: ${list.first}');
        }

        return results;
      } else {
        throw Exception('Gagal mengambil data Product. Status: ${response.statusCode}. Body: ${response.body}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan atau API: $e');
    }
  }
}
