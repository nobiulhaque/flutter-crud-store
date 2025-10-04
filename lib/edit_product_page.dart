import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'product_model.dart';
import 'product_controller.dart';

class EditProductPage extends StatelessWidget {
  final Product product;
  final ProductController controller = Get.find();

  EditProductPage({super.key, required this.product});

  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // pre-fill controllers
    titleController.text = product.title ?? "";
    priceController.text = product.price?.toString() ?? "";
    descController.text = product.description ?? "";

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter title" : null,
                ),
                TextFormField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: "Price"),
                  keyboardType: TextInputType.number,
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter price" : null,
                ),
                TextFormField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: "Description"),
                  maxLines: 22,
                ),
              ],
            ),
          ),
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
                  if (_formKey.currentState!.validate()) {
                    Product updated = Product(
                      id: product.id,
                      title: titleController.text,
                      price: double.tryParse(priceController.text) ?? 0,
                      description: descController.text,
                      category: product.category,
                      image: product.image,
                      rating: product.rating,
                    );

                    controller.updateProduct(product.id!, updated);
                    Get.back(); // go back after saving
                  }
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
                  "Save",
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
