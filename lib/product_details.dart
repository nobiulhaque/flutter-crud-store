import 'package:crud/edit_product_page.dart';
import 'package:crud/product_controller.dart';
import 'package:flutter/material.dart';
import 'product_model.dart';
import 'package:get/get.dart';

class ProductDetailsPage extends StatelessWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title ?? "Product Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(
              child: Image.network(
                product.image ?? "",
                height: 250,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),

            // Title
            Text(
              product.title ?? "No Title",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Price
            Text(
              "\$${product.price?.toStringAsFixed(2) ?? '0.00'}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            // Rating
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 20),
                Text(
                  "${product.rating?.rate?.toStringAsFixed(1) ?? "0.0"} "
                  "(${product.rating?.count ?? 0} reviews)",
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Description
            Text(
              product.description ?? "No description available",
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),

      // ✅ Buttons pinned at bottom
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          right: 25.0,
          left: 25.0,
          bottom: 35,
          top: 15,
        ),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to edit page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditProductPage(product: product),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  elevation: 6,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Edit",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // Delete the product
                  final controller = Get.find<ProductController>();
                  controller.deleteProduct(product.id!);
                  print("Delete ${product.title}");
                  Navigator.pop(context); // go back after delete
                },
                style: ElevatedButton.styleFrom(
                  elevation: 6,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.lightBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Delete",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
