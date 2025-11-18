import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ProductService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com/products',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  static const String _ProductEndpoint = '/Product';

  Future<List<ProductModel>> fetchProduct() async {
    try {
      final response = await _dio.get(_ProductEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> ProductDataList = response.data['data'];
        return ProductDataList.map(
          (json) => ProductModel.fromJson(json),
        ).toList();
      } else {
        throw Exception(
          'Gagal mengambil data Product. Status: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Terjadi kesalahan jaringan atau API: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan tidak terduga: $e');
    }
  }
}
