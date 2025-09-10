import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/product_model.dart';

class ProductWidget extends StatelessWidget {
  final Product product;
  final VoidCallback onDetailPressed;

  const ProductWidget({
    super.key,
    required this.product,
    required this.onDetailPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(product.name),
      trailing: TextButton(
        onPressed: onDetailPressed,
        child: const Text('Detalle'),
      ),
    );
  }
}