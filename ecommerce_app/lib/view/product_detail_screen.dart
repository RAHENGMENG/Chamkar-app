import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/cart_controller.dart';
import 'package:ecommerce_app/view/widgets/product_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart'; // Add this to pubspec.yaml for number formatting

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Local quantity state for this screen
    final RxInt quantity = 1.obs;

    // Currency Formatter for Khmer Riel
    final currencyFormat = NumberFormat("#,##0", "en_US");

    // Dynamic Background Color based on category
    Color bgColor = const Color(0xFFE8F5E9); 
    if (product['category'] == "Meat") bgColor = const Color(0xFFFFEBEE);
    if (product['category'] == "Fruits") bgColor = const Color(0xFFFFF3E0);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      body: Stack(
        children: [
          // 1. Header Image Section
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[900] : bgColor,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Hero(
              tag: product['image'] ?? 'product_image', 
              child: Padding(
                padding: const EdgeInsets.all(50),
                child: ProductImage(path: product['image'], fit: BoxFit.contain),
              ),
            ),
          ),

          // 2. Content Sheet
          DraggableScrollableSheet(
            initialChildSize: 0.6,
            minChildSize: 0.6,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.fromLTRB(25, 15, 25, 25),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1), 
                      blurRadius: 20, 
                      offset: const Offset(0, -5)
                    )
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    // Handle Bar
                    Center(
                      child: Container(
                        width: 50, 
                        height: 5, 
                        decoration: BoxDecoration(
                          color: Colors.grey[300], 
                          borderRadius: BorderRadius.circular(10)
                        )
                      )
                    ),
                    const SizedBox(height: 25),

                    // Name and Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['name'], 
                                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "១ គីឡូក្រាម, តម្លៃប៉ាន់ស្មាន", 
                                style: TextStyle(color: Colors.grey[500], fontSize: 15)
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "${currencyFormat.format(product['price'])} ៛",
                          style: const TextStyle(
                            fontSize: 26, 
                            fontWeight: FontWeight.bold, 
                            color: Color(0xFF43A047)
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Tags
                    Row(
                      children: [
                        _buildTag(Icons.store, product['seller'] ?? "អ្នកស្រែខ្មែរ", Colors.blue.withValues(alpha: 0.1), Colors.blue),
                        const SizedBox(width: 10),
                        _buildTag(Icons.eco, "ធម្មជាតិ", Colors.green.withValues(alpha: 0.1), Colors.green),
                      ],
                    ),

                    const SizedBox(height: 30),
                    const Text("សេចក្តីលម្អិត", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(
                      "ផលិតផលធម្មជាតិស្រស់ៗពីចម្ការដែលដាំដុះដោយមិនប្រើប្រាស់សារធាតុគីមី។ ធានាគុណភាព និងសុវត្ថិភាពសម្រាប់ក្រុមគ្រួសារលោកអ្នក។",
                      style: TextStyle(
                        color: isDark ? Colors.grey[400] : Colors.grey[700], 
                        height: 1.6, 
                        fontSize: 15
                      ),
                    ),

                    const SizedBox(height: 30),
                    
                    // Quantity Selector
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("ជ្រើសរើសបរិមាណ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () => quantity.value > 1 ? quantity.value-- : null, 
                                icon: const Icon(Icons.remove, size: 20)
                              ),
                              Obx(() => Text(
                                "${quantity.value}", 
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                              )),
                              IconButton(
                                onPressed: () => quantity.value++, 
                                icon: const Icon(Icons.add, size: 20, color: Color(0xFF43A047))
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // Add to Cart Button with Animated Total
                    Obx(() => SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A047),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          elevation: 0,
                        ),
                        onPressed: () {
                          // Loop through quantity and add to cart
                          for(int i=0; i < quantity.value; i++) {
                             cartController.addToCart(
                              product['name'], 
                              (product['price'] as num).toDouble(), 
                              product['image']
                            );
                          }
                          Get.snackbar(
                            "ជោគជ័យ", 
                            "បានដាក់ ${product['name']} ចូលក្នុងកន្ត្រក",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.green,
                            colorText: Colors.white
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                            const SizedBox(width: 12),
                            Text(
                              "ដាក់ចូលកន្ត្រក • ${currencyFormat.format(product['price'] * quantity.value)} ៛", 
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)
                            ),
                          ],
                        ),
                      ),
                    )).animate().slideY(begin: 0.3, duration: 400.ms),
                  ],
                ),
              );
            },
          ),

          // 3. Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.white.withValues(alpha: 0.9),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
                onPressed: () => Get.back(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(IconData icon, String text, Color bg, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}