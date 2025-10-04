

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'product_model.dart';

class ProductService {
  static const String _baseUrl = "https://fakestoreapi.com/products";

  // Fetch products (GET)
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products: ${response.body}");
    }
  }

  // Add product (POST)
  Future<Product> addProduct(Product product) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to add product: ${response.body}");
    }
  }

  // Update product (PUT)
  Future<Product> updateProduct(int id, Product product) async {
    final response = await http.put(
      Uri.parse("$_baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(product.toJson()),
    );
    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to update product: ${response.body}");
    }
  }

// Delete product (DELETE)
  Future<void> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse("$_baseUrl/$id"));
    if (response.statusCode != 200) {
      throw Exception("Failed to delete product: ${response.body}");
    }
  }

ProductService();

}


