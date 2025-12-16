import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/Product Card/Product_Model.dart';

class ProductApiService {
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(
      Uri.parse(
        "https://dummyjson.com/products/category/groceries",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
}
