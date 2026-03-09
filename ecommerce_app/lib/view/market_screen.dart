import 'dart:io'; 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart'; 
import 'package:ecommerce_app/controller/cart_controller.dart'; 
import 'package:ecommerce_app/controller/wishlist_controller.dart';
import 'package:ecommerce_app/view/checkout_screen.dart';
import 'package:ecommerce_app/view/product_detail_screen.dart';
import 'package:ecommerce_app/view/home_screen.dart'; 

class MarketScreen extends StatelessWidget {
  MarketScreen({super.key});

  final HomeProductController homeController = Get.find<HomeProductController>();
  final CartController cartController = Get.find<CartController>(); 
  final WishlistController wishlistController = Get.find<WishlistController>();
  
  final Color primaryGreen = const Color(0xFF43A047);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('marketplace'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, 
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: _buildCategoryFilter(),
          ),
          // ✅ បោះ context ចូលទៅក្នុង Function
          Expanded(child: _buildProductGrid(context)), 
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Obx(() {
        if (cartController.cartItems.isEmpty) return const SizedBox.shrink();
        
        return FloatingActionButton.extended(
          backgroundColor: primaryGreen,
          onPressed: () => Get.to(() => CheckoutScreen()), 
          icon: const Icon(Icons.shopping_cart, color: Colors.white),
          label: Text(
            "${cartController.cartItems.length} ${'items'.tr} | ${CurrencyUtils.format(cartController.totalPrice.value)}",
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ).animate().scale(); 
      }),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: homeController.categories.length,
        itemBuilder: (context, index) {
          final category = homeController.categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Obx(() { 
              bool isSelected = homeController.selectedCategory.value == category;
              return ChoiceChip(
                label: Text(category.toLowerCase().tr),
                selected: isSelected,
                selectedColor: primaryGreen,
                backgroundColor: Get.isDarkMode ? Colors.grey[800] : Colors.white,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : (Get.isDarkMode ? Colors.white70 : Colors.black54),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    color: isSelected ? primaryGreen : (Get.isDarkMode ? Colors.transparent : Colors.grey.shade300)
                  ),
                ),
                onSelected: (bool selected) {
                  homeController.changeCategory(category); 
                },
              );
            }),
          );
        },
      ),
    );
  }

  // ✅ បន្ថែម (BuildContext context) នៅទីនេះ
  Widget _buildProductGrid(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() { 
      var filteredProducts = homeController.filteredProducts; 
      if (filteredProducts.isEmpty) return Center(child: Text('no_products'.tr));

      return GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          childAspectRatio: 0.72, 
          crossAxisSpacing: 12, 
          mainAxisSpacing: 12,
        ),
        itemCount: filteredProducts.length,
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          final isAsset = product['image'].toString().startsWith('assets/');

          return GestureDetector(
            onTap: () => Get.to(() => ProductDetailScreen(product: product)),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor, 
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? 0.3 : 0.03), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Center(
                          child: Hero(
                            tag: "market_${product['name']}", 
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: isAsset
                                ? Image.asset(product["image"], fit: BoxFit.contain)
                                : Image.file(File(product["image"]), fit: BoxFit.cover),
                            ),
                          )
                        ),
                        Positioned(
                          top: 8, right: 8,
                          child: Obx(() => GestureDetector(
                            onTap: () => wishlistController.toggleWishlist(product),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), shape: BoxShape.circle),
                              child: Icon(
                                wishlistController.isFavorite(product['name']) ? Icons.favorite : Icons.favorite_border,
                                size: 18, 
                                color: wishlistController.isFavorite(product['name']) ? Colors.red : Colors.grey[600],
                              ),
                            ),
                          )),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product["name"], style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              CurrencyUtils.format(product["price"]), 
                              style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 14)
                            ),
                            GestureDetector(
                              onTap: () {
                                cartController.addToCart(product["name"], (product["price"] as num).toDouble(), product["image"]);
                                // ✅ កែ duration ទៅជាទម្រង់ Standard Dart
                                Get.snackbar(
                                  "ជោគជ័យ", 
                                  "បានដាក់ចូលកន្ត្រក", 
                                  snackPosition: SnackPosition.BOTTOM, 
                                  duration: const Duration(seconds: 1)
                                );
                              },
                              child: Icon(Icons.add_circle, color: primaryGreen, size: 28),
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
        },
      );
    });
  }
}