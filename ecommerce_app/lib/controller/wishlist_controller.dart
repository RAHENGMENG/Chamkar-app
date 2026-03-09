import 'package:get/get.dart';

class WishlistController extends GetxController {
  var wishlistItems = <Map<String, dynamic>>[].obs;

  void toggleWishlist(Map<String, dynamic> product) {
    // ឆែកតាមឈ្មោះផលិតផលដើម្បីកុំឱ្យជាន់គ្នា
    int index = wishlistItems.indexWhere((item) => item['name'] == product['name']);
    if (index != -1) {
      wishlistItems.removeAt(index);
    } else {
      wishlistItems.add(product);
    }
  }

  bool isFavorite(String productName) {
    return wishlistItems.any((item) => item['name'] == productName);
  }
}