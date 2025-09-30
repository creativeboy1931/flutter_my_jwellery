import 'package:dio/dio.dart';
import 'package:get/instance_manager.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/data/network/dio_client.dart';

class ProductServices {
  final DioClient _client = Get.find<DioClient>();

  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await _client.get(
        '/products',
      ); // Assuming baseUrl is set
      final data = response.data;

      if (data is List) {
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unknown error: $e');
    }
  }
}
