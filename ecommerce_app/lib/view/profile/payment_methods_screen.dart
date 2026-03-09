import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/cart_controller.dart';
//import 'package:ecommerce_app/controller/order_controller.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // គណនាតម្លៃជាដុល្លារ (អត្រាប្តូរប្រាក់បច្ចុប្បន្ន 4100)
    double totalUsd = cartController.totalPrice.value;
    double totalRiel = totalUsd * 4100;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Checkout", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF43A047),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ១. Order Summary Card
            _buildOrderSummary(totalUsd, totalRiel, isDark),
            const SizedBox(height: 30),
            
            const Text("ជ្រើសរើសវិធីបង់ប្រាក់", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'KantumruyPro')),
            const SizedBox(height: 15),

            // ២. បញ្ជីវិធីបង់ប្រាក់ (Payment Options)
            _buildPaymentTile(
              context, "ABA Bank (KHQR)", "assets/images/aba.png", Colors.blue.shade900,
              () => _confirmPayment(context, "ABA Bank")
            ),
            _buildPaymentTile(
              context, "ACLEDA ToanChet", "assets/images/acleda.png", Colors.blue.shade700,
              () => _confirmPayment(context, "ACLEDA")
            ),
            _buildPaymentTile(
              context, "បង់ប្រាក់ពេលទទួល (COD)", "assets/images/cod.png", Colors.orange,
              () => _confirmPayment(context, "COD")
            ),
          ],
        ),
      ),
    );
  }

  // Widget បង្ហាញតម្លៃសរុបឱ្យស្អាត
  Widget _buildOrderSummary(double usd, double riel, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          _buildPriceRow("តម្លៃទំនិញសរុប", "\$${usd.toStringAsFixed(2)}", isDark, isTotal: false),
          const Divider(height: 25),
          _buildPriceRow("ទឹកប្រាក់ត្រូវបង់ (USD)", "\$${usd.toStringAsFixed(2)}", isDark, isTotal: true),
          _buildPriceRow("ទឹកប្រាក់ត្រូវបង់ (Riel)", "${riel.toStringAsFixed(0)} ៛", isDark, isTotal: false),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, bool isDark, {required bool isTotal}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isTotal ? (isDark ? Colors.white : Colors.black) : Colors.grey, 
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 16 : 14)),
          Text(value, style: TextStyle(fontSize: isTotal ? 20 : 16, fontWeight: FontWeight.bold, 
            color: isTotal ? const Color(0xFF43A047) : (isDark ? Colors.white : Colors.black))),
        ],
      ),
    );
  }

  Widget _buildPaymentTile(BuildContext context, String title, String icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Icon(Icons.account_balance_wallet, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        trailing: const Icon(Icons.radio_button_off, size: 20),
        onTap: onTap,
      ),
    );
  }

  // Logic នៃការបញ្ជាក់ការបង់ប្រាក់
  void _confirmPayment(BuildContext context, String method) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.security, size: 50, color: Colors.green),
            const SizedBox(height: 15),
            Text("បញ្ជាក់ការបង់ប្រាក់តាម $method", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            const Text("តើអ្នកពិតជាចង់បន្តការបង់ប្រាក់នេះមែនទេ?", textAlign: TextAlign.center),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(child: OutlinedButton(onPressed: () => Get.back(), child: const Text("បោះបង់"))),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF43A047)),
                    onPressed: () {
                      Get.back();
                      // ✅ ហៅ Logic បង់ប្រាក់ពី CartController
                      Get.find<CartController>().processPayment();
                    },
                    child: const Text("បង់ប្រាក់ឥឡូវនេះ", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}