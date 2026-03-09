import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShoppingController extends GetxController {
  var allProducts = <Map<String, dynamic>>[
    {
      "id": 1, "name": "ស្ពៃក្តោប (Cabbage)", "price": 3000.0, "image": "assets/images/Cabbage.jpg",
      "category": "Vegetables", "seller": "Mr. Dara", "isApproved": true, "isFavorite": false.obs,
    },
    {
      "id": 2, "name": "ប៉េងប៉ោះ (Tomato)", "price": 4500.0, "image": "assets/images/Tomato.jpg",
      "category": "Vegetables", "seller": "Ms. Bopha", "isApproved": false, "isFavorite": false.obs,
    },
    {
      "id": 3, "name": "សាច់គោ (Beef)", "price": 35000.0, "image": "assets/images/Beef.jpg",
      "category": "Meat", "seller": "Lucky Market", "isApproved": true, "isFavorite": false.obs,
    },
  ].obs;

  var selectedCategory = 'All'.obs;

  void approveProduct(Map<String, dynamic> product) {
    int index = allProducts.indexWhere((p) => p['id'] == product['id']);
    if (index != -1) {
      var updatedProduct = Map<String, dynamic>.from(allProducts[index]);
      updatedProduct['isApproved'] = true;
      allProducts[index] = updatedProduct;
      allProducts.refresh();
    }
  }

  void toggleFavorite(Map<String, dynamic> product) {
    product['isFavorite'].value = !product['isFavorite'].value;
    Get.snackbar("Wishlist", product['isFavorite'].value ? "បន្ថែមជោគជ័យ" : "ដកចេញជោគជ័យ",
        snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.white);
  }

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory.value == 'All') {
      return allProducts.where((p) => p['isApproved'] == true).toList();
    }
    return allProducts.where((p) => p['category'] == selectedCategory.value && p['isApproved'] == true).toList();
  }

  void changeCategory(String category) => selectedCategory.value = category;
}