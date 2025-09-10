import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/product_model.dart';
import 'package:flutter_application_7/pages/registre_producto.dart';
import 'package:flutter_application_7/services/product_service.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  void _deleteProduct(BuildContext context) async {
    try {
      await ProductService().deleteProduct(product.id);
      Navigator.pop(context, true); 
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al eliminar: $e')),
      );
    }
  }


  void _editProduct(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductRegisterPage(product: product),
      ),
    );
    if (result == true) {
      Navigator.pop(context, true); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${product.id}'),
            Text('Descripción: ${product.description}'),
            Text('Precio: \$${product.price.toStringAsFixed(2)}'),
            Text('Categoría: ${product.category}'),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => _editProduct(context),
                  child: const Text('Editar'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _deleteProduct(context),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Eliminar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}