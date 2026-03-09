import 'dart:io'; // ✅ Added this import for File handling
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/shopping_controller.dart';

class AdminApprovalScreen extends StatelessWidget {
  const AdminApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ShoppingController controller = Get.put(ShoppingController()); 
    final primaryGreen = const Color(0xFF43A047);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Product Approvals", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [Tab(text: "Pending Review"), Tab(text: "Approved")],
          ),
        ),
        body: TabBarView(
          children: [
            Obx(() {
              var pendingList = controller.allProducts.where((p) => p['isApproved'] == false).toList();
              if (pendingList.isEmpty) return const Center(child: Text("មិនមានផលិតផលរង់ចាំអនុម័តទេ"));
              return _buildProductList(pendingList, controller, isPending: true);
            }),
            Obx(() {
              var approvedList = controller.allProducts.where((p) => p['isApproved'] == true).toList();
              if (approvedList.isEmpty) return const Center(child: Text("មិនមានផលិតផលដែលបានអនុម័តទេ"));
              return _buildProductList(approvedList, controller, isPending: false);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildProductList(List<Map<String, dynamic>> products, ShoppingController controller, {required bool isPending}) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        
        // ✅ Determine if the image is an asset or a local file
        final isAsset = product['image'].toString().startsWith('assets/');

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              // ✅ Correctly display either an asset or a file image
              child: isAsset 
                  ? Image.asset(product['image'], width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image))
                  : Image.file(File(product['image']), width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image)),
            ),
            title: Text(product['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Shop: ${product['seller']} \nPrice: ${product['price']}៛"),
            trailing: isPending
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                    onPressed: () {
                      controller.approveProduct(product);
                      Get.snackbar("ជោគជ័យ", "បានអនុម័តផលិតផល!", backgroundColor: Colors.green, colorText: Colors.white);
                    },
                    child: const Text("Approve Is Success"),
                  )
                : const Icon(Icons.check_circle, color: Colors.green),
          ),
        );
      },
    );
  }
}