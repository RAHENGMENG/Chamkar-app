import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/order_controller.dart';
import 'package:ecommerce_app/model/order_model.dart';
import 'package:ecommerce_app/view/profile/order_detail_screen.dart'; // ត្រូវប្រាកដថា Path ត្រូវ
import 'package:ecommerce_app/utils/currency_utils.dart'; 
import 'package:intl/intl.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrderController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryGreen = const Color(0xFF43A047);

    return DefaultTabController(
      length: 5, // ✅ កែពី 4 ទៅ 5 ព្រោះថែម Tab បោះបង់
      child: Scaffold(
        backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
        appBar: AppBar(
          title: const Text('បញ្ជីការកុម្ម៉ង់', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          centerTitle: true,
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: Colors.white,
            indicatorWeight: 4,
            labelStyle: TextStyle(fontFamily: 'KantumruyPro', fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: "ទាំងអស់"),
              Tab(text: "កំពុងរៀបចំ"),
              Tab(text: "កំពុងដឹក"),
              Tab(text: "ទទួលបាន"),
              Tab(text: "បោះបង់"), // ✅ ថែម Tab នេះ
            ],
          ),
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator(color: primaryGreen));
          }
          if (controller.myOrders.isEmpty) return _buildEmptyState();

          return TabBarView(
            children: [
              _buildOrderList(controller.myOrders, isDark),
              _buildOrderList(controller.myOrders.where((o) => o.status == 'Processing').toList(), isDark),
              _buildOrderList(controller.myOrders.where((o) => o.status == 'Shipping').toList(), isDark),
              _buildOrderList(controller.myOrders.where((o) => o.status == 'Delivered').toList(), isDark),
              _buildOrderList(controller.myOrders.where((o) => o.status == 'Cancelled').toList(), isDark), // ✅ ថែមបញ្ជីនេះ
            ],
          );
        }),
      ),
    );
  }

  Widget _buildOrderList(List<OrderModel> orders, bool isDark) {
    if (orders.isEmpty) return _buildEmptyState();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        var order = orders[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              if(!isDark) BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
            ],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Get.to(() => OrderDetailScreen(order: order)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      _buildStatusBadge(order.status),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: order.items.isNotEmpty 
                          ? Image.asset(order.items[0].image, width: 70, height: 70, fit: BoxFit.cover, errorBuilder: (c,e,s) => Container(width: 70, height: 70, color: Colors.grey[200]))
                          : Container(width: 70, height: 70, color: Colors.grey[200]),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(order.items.isNotEmpty ? order.items[0].name : "ទំនិញ", 
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1),
                            const SizedBox(height: 4),
                            Text("កាលបរិច្ឆេទ: ${DateFormat('dd/MM/yyyy').format(order.date)}", 
                                style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                            const SizedBox(height: 8),
                            Text(
                              CurrencyUtils.format(order.totalAmount),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF43A047)),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ✅ Update ពណ៌ Badge ឱ្យស្គាល់ពាក្យ Cancelled
  Widget _buildStatusBadge(String status) {
    Color color = Colors.orange;
    String text = "កំពុងរៀបចំ";
    
    if (status == 'Shipping') { color = Colors.blue; text = "កំពុងដឹក"; }
    else if (status == 'Delivered') { color = Colors.green; text = "ទទួលបាន"; }
    else if (status == 'Cancelled') { color = Colors.red; text = "បានបោះបង់"; } // ✅ ថែមលក្ខខណ្ឌនេះ

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text("មិនទាន់មានការកុម្ម៉ង់នៅឡើយទេ", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}