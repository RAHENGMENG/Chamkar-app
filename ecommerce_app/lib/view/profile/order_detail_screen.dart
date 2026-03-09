import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/model/order_model.dart';
import 'package:ecommerce_app/utils/currency_utils.dart';
import 'package:intl/intl.dart';
import 'package:ecommerce_app/controller/order_controller.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderModel initialOrder;
  
  const OrderDetailScreen({super.key, required OrderModel order}) : initialOrder = order;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = const Color(0xFF43A047);
    
    // ហៅ Controller មកប្រើ
    final orderController = Get.find<OrderController>();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("ព័ត៌មានលម្អិត", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // ✅ ប្រើ Obx រុំ Body ដើម្បីឱ្យវា Reactive ពេល Status ផ្លាស់ប្តូរ
      body: Obx(() {
        // ទាញទិន្នន័យ Order ថ្មីជានិច្ចពី Controller តាមរយៈ ID
        final currentOrder = orderController.myOrders.firstWhere(
          (o) => o.id == initialOrder.id,
          orElse: () => initialOrder,
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 1. Order ID, Date & Status Header
              _buildCard(
                isDark: isDark,
                child: Column(
                  children: [
                    _buildInfoRow("លេខកូដកុម្ម៉ង់", currentOrder.id, isDark),
                    const SizedBox(height: 10),
                    _buildInfoRow("កាលបរិច្ឆេទ", DateFormat('dd/MM/yyyy HH:mm').format(currentOrder.date), isDark),
                    const Divider(height: 15),
                    
                    // ✅ Status Badge ដែល Update ពណ៌ និងអក្សរភ្លាមៗ
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("ស្ថានភាព", style: TextStyle(color: Colors.grey[600])),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getStatusColor(currentOrder.status).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: _getStatusColor(currentOrder.status)),
                          ),
                          child: Text(
                            _getStatusText(currentOrder.status),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: _getStatusColor(currentOrder.status),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 2. Product Items (Receipt Style)
              _buildCard(
                isDark: isDark,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("មុខទំនិញ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 16),
                    ...currentOrder.items.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(item.image, width: 50, height: 50, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image, size: 50)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    Text("${item.quantity} x ${CurrencyUtils.format(item.price)}",
                                        style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                                  ],
                                ),
                              ),
                              Text(CurrencyUtils.format(item.quantity * item.price),
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            ],
                          ),
                        )),
                    const Divider(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("សរុបរួម", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(CurrencyUtils.format(currentOrder.totalAmount),
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryGreen)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3. Shipping Address
              _buildCard(
                isDark: isDark,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on, color: primaryGreen, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("អាសយដ្ឋានដឹកជញ្ជូន", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 4),
                          Text(currentOrder.shippingAddress.isNotEmpty ? currentOrder.shippingAddress : "Phnom Penh, Cambodia",
                              style: TextStyle(color: Colors.grey[600], height: 1.5)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
      
      // ✅ ប្រើ Obx រុំ BottomAction ដើម្បីឱ្យប៊ូតុង Cancel បាត់ពេល Status ប្តូរទៅជា Cancelled
      bottomNavigationBar: Obx(() {
        final currentOrder = orderController.myOrders.firstWhere(
          (o) => o.id == initialOrder.id,
          orElse: () => initialOrder,
        );
        return _buildBottomAction(primaryGreen, context, orderController, currentOrder);
      }),
    );
  }

  // --- Helper Widgets ---

  Widget _buildCard({required bool isDark, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [if (!isDark) BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: child,
    );
  }

  Widget _buildInfoRow(String label, String value, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600])),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  // --- Status Helpers ---
  Color _getStatusColor(String status) {
    if (status == 'Cancelled') return Colors.red;
    if (status == 'Processing') return Colors.orange;
    if (status == 'Shipping') return Colors.blue;
    if (status == 'Delivered') return Colors.green;
    return const Color(0xFF43A047);
  }

  String _getStatusText(String status) {
    if (status == 'Cancelled') return "បានបោះបង់";
    if (status == 'Processing') return "កំពុងរៀបចំ";
    if (status == 'Shipping') return "កំពុងដឹកជញ្ជូន";
    if (status == 'Delivered') return "ទទួលបានរួចរាល់";
    return status;
  }

  // ✅ ប៊ូតុង Action ខាងក្រោម
  Widget _buildBottomAction(Color primaryGreen, BuildContext context, OrderController orderCtrl, OrderModel order) {
    final bool canCancel = order.status == 'Processing' || order.status == 'Pending';
    final bool isCancelled = order.status == 'Cancelled';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // បង្ហាញប៊ូតុងពណ៌ក្រហមបែប Outlined ប្រសិនបើអាច Cancel បាន
            if (canCancel)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity, height: 55,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Get.defaultDialog(
                        title: "បញ្ជាក់ការបោះបង់",
                        titleStyle: const TextStyle(fontWeight: FontWeight.bold),
                        middleText: "តើអ្នកពិតជាចង់បោះបង់ការកុម្ម៉ង់នេះមែនទេ?",
                        textConfirm: "បាទ/ចាស",
                        textCancel: "ទេ",
                        confirmTextColor: Colors.white,
                        buttonColor: Colors.red,
                        onConfirm: () {
                          orderCtrl.cancelOrder(order.id);
                          Get.back(); // គ្រាន់តែបិទ Dialog ប៉ុណ្ណោះ
                        },
                      );
                    },
                    child: const Text("បោះបង់ការកុម្ម៉ង់", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ),

            // ប៊ូតុងត្រឡប់ក្រោយ (ប្តូរពណ៌ជាប្រផេះប្រសិនបើបាន Cancel រួច)
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCancelled ? Colors.grey[400] : primaryGreen,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                onPressed: () => Get.back(),
                child: Text(
                  isCancelled ? "ការកុម្ម៉ង់ត្រូវបានបោះបង់" : "ត្រឡប់ក្រោយ",
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}