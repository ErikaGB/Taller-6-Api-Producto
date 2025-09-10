import 'dart:convert';
import 'package:flutter_application_7/models/product_model.dart';
import 'package:http/http.dart' as http;


class ProductService {
  final String _baseUrl = 'https://localhost:7059/Product';

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/GetProducts'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar productos');
    }
  }

  Future<void> deleteProduct(int id) async {
  final response = await http.post(
    Uri.parse('$_baseUrl/DeleteProduct'),
    headers: {
      'Content-Type': 'application/json',
      'id': id.toString(),  // Aquí va el id en el header
    },
  );

  if (response.statusCode != 200) {
    throw Exception('Error al eliminar producto');
  }
}

  Future<void> addProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/CreateProduct'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Error al agregar producto');
    }
  }

  Future<bool> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/CreateProduct'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );
    
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception('Error al crear producto');
    }
  }

  Future<bool> updateProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/UpdateProduct'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );
    
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception('Error al actualizar producto');
    }
  }
}