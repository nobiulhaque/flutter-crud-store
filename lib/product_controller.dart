import 'package:get/get.dart';
import 'product_model.dart';
import 'product_service.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  var filteredProducts = <Product>[].obs;
  var isLoading = true.obs;

  final ProductService _service = ProductService();

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  // Fetch products (GET)
  void fetchProducts() async {
    try {
      isLoading(true);
      var fetchedProducts = await _service.fetchProducts();
      products.value = fetchedProducts;

      // Important: initialize filteredProducts
      filteredProducts.value = fetchedProducts;
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      isLoading(false);
    }
  }

  // Search function
  void searchProducts(String query) {
    print("Searching for: $query");
    if (query.isEmpty) {
      filteredProducts.value = products;
    } else {
      filteredProducts.value = products
          .where((p) => p.title!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  // Add product (POST)
  Future<void> addProduct(Product product) async {
    try {
      Product newProduct = await _service.addProduct(product);
      products.add(newProduct); // update observable list
    } catch (e) {
      print("Error adding product: $e");
    }
  }

  // Update product (PUT)
  Future<void> updateProduct(int id, Product updatedProduct) async {
    try {
      Product newProduct = await _service.updateProduct(id, updatedProduct);

      // replace product in the list
      int index = products.indexWhere((p) => p.id == id);
      if (index != -1) {
        products[index] = newProduct;
      }
    } catch (e) {
      print("Error updating product: $e");
    }
  }

  // Delete product (DELETE)
  Future<void> deleteProduct(int id) async {
    try {
      await _service.deleteProduct(id);
      products.removeWhere((p) => p.id == id);
    } catch (e) {
      print("Error deleting product: $e");
    }
  }
}
