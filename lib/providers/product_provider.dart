import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> products = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchProducts() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      products = await _apiService.fetchProducts();
    } catch (e) {
      error = "Failed to load products";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
