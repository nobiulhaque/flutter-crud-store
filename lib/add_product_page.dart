import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'product_controller.dart';
import 'product_model.dart';

class AddProductPage extends StatelessWidget {
  AddProductPage({super.key});

  final ProductController controller = Get.find();

  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final descController = TextEditingController();
  final imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Product Name"),
                validator: (val) => val == null || val.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                validator: (val) => val == null || val.isEmpty ? "Enter price" : null,
              ),
              TextFormField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
                maxLines: 3,
              ),
              TextFormField(
                controller: imageController,
                decoration: const InputDecoration(labelText: "Image URL"),
                validator: (val) => val == null || val.isEmpty ? "Enter image URL" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    Product newProduct = Product(
                      title: titleController.text,
                      price: double.tryParse(priceController.text) ?? 0,
                      description: descController.text,
                      image: imageController.text,
                      category: "electronics", // default category
                    );

                    await controller.addProduct(newProduct);
                    Get.back(); // go back after adding
                  }
                },
                child: const Text("Add Product"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
