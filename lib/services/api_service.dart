import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<List<Product>> fetchProducts() async {
    final response = await _dio.get('https://www.jsonkeeper.com/b/QXODW');

    return (response.data as List).map((e) => Product.fromJson(e)).toList();
  }
}
