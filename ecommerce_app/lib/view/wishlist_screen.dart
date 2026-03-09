import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/wishlist_controller.dart';
import 'package:ecommerce_app/controller/cart_controller.dart'; 
import 'package:ecommerce_app/view/product_detail_screen.dart';
import 'package:intl/intl.dart';

class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});

  // ✅ ប្រើ Get.find() ដើម្បីយកទិន្នន័យដែលចែករំលែករួមគ្នាពី main.dart
  final WishlistController wishlistController = Get.find<WishlistController>();
  final CartController cartController = Get.find<CartController>();
  
  final Color primaryGreen = const Color(0xFF43A047);
  final rielFormat = NumberFormat("#,##0", "en_US");

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("បញ្ជីចង់បាន (Wishlist)", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: Obx(() {
        if (wishlistController.wishlistItems.isEmpty) {
          return _buildEmptyWishlist();
        }

        return GridView.builder(
          padding: const EdgeInsets.all(15),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.72,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemCount: wishlistController.wishlistItems.length,
          itemBuilder: (context, index) {
            var product = wishlistController.wishlistItems[index];
            return _buildWishlistCard(context, product, isDark);
          },
        );
      }),
    );
  }

  Widget _buildWishlistCard(BuildContext context, Map<String, dynamic> product, bool isDark) {
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product: product)),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.03),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: Hero(
                      tag: "wishlist_${product['name']}", 
                      child: Image.asset(product["image"], fit: BoxFit.contain),
                    ),
                  ),
                  Positioned(
                    top: 8, right: 8,
                    child: GestureDetector(
                      onTap: () => wishlistController.toggleWishlist(product),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.favorite, size: 20, color: Colors.red),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product["name"],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${rielFormat.format(product["price"])} ៛",
                        style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: () {
                          cartController.addToCart(
                            product["name"],
                            (product["price"] as num).toDouble(),
                            product["image"]
                          );
                          Get.snackbar(
                            "ជោគជ័យ",
                            "បានដាក់ ${product['name']} ចូលកន្ត្រក",
                            snackPosition: SnackPosition.BOTTOM,
                            duration: 1.seconds,
                            backgroundColor: primaryGreen.withOpacity(0.1),
                            colorText: primaryGreen,
                          );
                        },
                        child: Icon(Icons.add_circle, color: primaryGreen, size: 30),
                      )
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(35),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.favorite_border, size: 80, color: Colors.grey[400]),
          ),
          const SizedBox(height: 30),
          const Text(
            "មិនទាន់មានទំនិញដែលអ្នកចង់បានទេ", 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 8),
          Text(
            "ស្វែងរកផលិតផលដែលអ្នកចូលចិត្តនៅទីនេះ!", 
            style: TextStyle(color: Colors.grey[500], fontSize: 13)
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {
              // Action ទៅរកទំនិញ
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryGreen,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              elevation: 0,
            ),
            child: const Text(
              "ទៅទិញទំនិញឥឡូវនេះ", 
              style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)
            ),
          )
        ],
      ),
    );
  }
}