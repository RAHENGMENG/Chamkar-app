import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';
import 'package:ecommerce_app/controller/shopping_controller.dart';
import 'package:ecommerce_app/view/seller_add_product_screen.dart';

class SellerDashboardScreen extends StatelessWidget {
  const SellerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final shoppingController = Get.put(ShoppingController()); // ហៅ Controller មកប្រើ
    final Color sellerColor = const Color(0xFFE65100); // ពណ៌ទឹកក្រូចសម្រាប់ Seller

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // ពណ៌ Background ស្រាល
      appBar: AppBar(
        title: const Text("Seller Dashboard", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: sellerColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white), 
            onPressed: () => authController.logout()
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Profile Card & Stats
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [sellerColor, sellerColor.withValues(alpha: 0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: sellerColor.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: const AssetImage('assets/images/user_placeholder.png'), // ដាក់រូប Profile បើមាន
                          child: const Icon(Icons.store, color: Colors.grey),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => Text(authController.currentUser.value?.shopName ?? "ហាងរបស់ខ្ញុំ", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
                          Obx(() => Text("ម្ចាស់ហាង: ${authController.currentUser.value?.name ?? 'Seller'}", style: const TextStyle(color: Colors.white70))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  // Statistics Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatItem("ទំនិញសរុប", "${shoppingController.allProducts.length}", Icons.inventory_2),
                      Container(height: 40, width: 1, color: Colors.white30),
                      _buildStatItem("រង់ចាំ (Pending)", "2", Icons.hourglass_top), // តួលេខឧទាហរណ៍
                      Container(height: 40, width: 1, color: Colors.white30),
                      _buildStatItem("ការលក់", "150+", Icons.attach_money),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            const Text("ម៉ឺនុយគ្រប់គ្រង", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 15),

            // 2. Menu Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.1,
              children: [
                _buildMenuCard(
                  title: "បន្ថែមទំនិញថ្មី", 
                  subtitle: "Add Product",
                  icon: Icons.add_circle, 
                  color: sellerColor, 
                  onTap: () => Get.to(() => const SellerAddProductScreen())
                ),
                _buildMenuCard(title: "ស្តុកទំនិញ", subtitle: "Inventory", icon: Icons.list_alt, color: Colors.blue, onTap: () {}),
                _buildMenuCard(title: "ការកុម្ម៉ង់", subtitle: "Orders", icon: Icons.local_shipping, color: Colors.green, onTap: () {}),
                _buildMenuCard(title: "កំណត់", subtitle: "Settings", icon: Icons.settings, color: Colors.blueGrey, onTap: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _buildMenuCard({required String title, required String subtitle, required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.circular(20), 
          boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 15),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}