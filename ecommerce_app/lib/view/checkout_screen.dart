import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/cart_controller.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';

class CheckoutScreen extends StatelessWidget {
  CheckoutScreen({super.key});

  final CartController cartController = Get.find<CartController>();
  final AuthController authController = Get.find<AuthController>();

  final Color primaryGreen = const Color(0xFF43A047);

  // ✅ Smart Currency Formatter
  String _formatPrice(double price) {
    if (price >= 100) return "${price.toInt()} ៛"; 
    int riel = (price * 4000).toInt();
    return "\$${price.toStringAsFixed(2)} ($riel ៛)";
  }

  @override
  Widget build(BuildContext context) {
    // លុប backgroundColor ពណ៌សចោល
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ការទូទាត់ (Checkout)",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.transparent, // ✅ ឲ្យវាថ្លាដើរតាម Theme
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("📍 អាសយដ្ឋានដឹកជញ្ជូន"),
            _buildAddressCard(context),

            const SizedBox(height: 25),

            _buildSectionHeader("📦 សេចក្តីសង្ខេបទំនិញ"),
            _buildOrderSummaryCard(context),

            const SizedBox(height: 25),

            _buildSectionHeader("💳 ជ្រើសរើសវិធីបង់ប្រាក់"),
            const SizedBox(height: 10),
            _buildPaymentOption(context, "ABA Bank", "assets/images/aba_logo.png", "ABA"),
            _buildPaymentOption(context, "ACLEDA Bank", "assets/images/acleda_logo.png", "ACLEDA"),
            _buildPaymentOption(context, "បង់ប្រាក់ពេលទទួល (COD)", "", "COD", isIcon: true),

            const SizedBox(height: 30),

            _buildTotalSection(),

            const SizedBox(height: 30),

            _buildActionButtons(context),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), // ✅ លុប color: Colors.black87
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // ✅ ប្រើ Theme Card Color
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.location_on, color: primaryGreen, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                      authController.currentUser.value?.name ?? "អតិថិជន",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    )),
                const SizedBox(height: 4),
                const Text(
                  "ផ្ទះលេខ 12, ផ្លូវ 2004, សង្កាត់ទឹកថ្លា, ខណ្ឌសែនសុខ, ភ្នំពេញ\nលេខទូរស័ព្ទ: 071 217 9684",
                  style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.4),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text("ប្តូរ", style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  Widget _buildOrderSummaryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // ✅ ប្រើ Theme Card Color
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Obx(() => Column(
            children: [
              ...cartController.cartItems.map((item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "${item['name']} x${item['qty']}",
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                        Text(
                          _formatPrice(item['price'] * item['qty']), // ✅ Format លុយខ្មែរ
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                  )),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(thickness: 1, color: Colors.grey),
              ),
              _buildSummaryRow("សរុបទំនិញ", _formatPrice(cartController.totalPrice.value)),
              _buildSummaryRow("សេវាដឹកជញ្ជូន", "0 ៛"),
            ],
          )),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(BuildContext context, String title, String imagePath, String value, {bool isIcon = false}) {
    return Obx(() {
      bool isSelected = cartController.selectedPaymentMethod.value == value;
      return GestureDetector(
        onTap: () => cartController.selectedPaymentMethod.value = value,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor, // ✅ ប្រើ Theme Card Color
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isSelected ? primaryGreen : Theme.of(context).dividerColor, // ✅ Dynamic Border
              width: 2,
            ),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2))
            ],
          ),
          child: Row(
            children: [
              isIcon
                  ? Icon(Icons.delivery_dining_rounded, color: primaryGreen, size: 35)
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        imagePath,
                        width: 35,
                        height: 35,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Icon(Icons.account_balance_wallet, color: primaryGreen, size: 30),
                      ),
                    ),
              const SizedBox(width: 15),
              Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              const Spacer(),
              Icon(
                isSelected ? Icons.check_circle : Icons.radio_button_off,
                color: isSelected ? primaryGreen : Colors.grey.shade400,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTotalSection() {
    return Obx(() => Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("សរុបទឹកប្រាក់ត្រូវបង់", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(
            _formatPrice(cartController.totalPrice.value), // ✅ Format លុយនៅទីនេះ
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryGreen),
          ),
        ],
      ),
    ));
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Get.back(),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Colors.redAccent),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text("បោះបង់", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: () {
              if (cartController.selectedPaymentMethod.value == "COD") {
                cartController.processPayment();
              } else {
                _showQRCodeDialog(context);
              }
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: primaryGreen,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text(
              "បញ្ជាក់ការកុម្ម៉ង់",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  void _showQRCodeDialog(BuildContext context) {
    Get.defaultDialog(
      title: "ស្កេនដើម្បីបង់ប្រាក់",
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      backgroundColor: Theme.of(context).cardColor, // ✅ ឲ្យ Dialog ដូរពណ៌តាម Theme
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white, // រក្សាពណ៌សសម្រាប់ QR Code អោយស្រួលស្កេន
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Image.asset(
              cartController.selectedPaymentMethod.value == "ABA"
                  ? "assets/images/aba_qr.jpg"
                  : "assets/images/acleda_qr.jpg",
              height: 240,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.qr_code_2_rounded, size: 180, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 20),
          const Text("ចំនួនទឹកប្រាក់", style: TextStyle(color: Colors.grey, fontSize: 14)),
          Obx(() => Text(
                _formatPrice(cartController.totalPrice.value),
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: primaryGreen),
              )),
          const SizedBox(height: 10),
          const Text(
            "សូមស្កេន QR Code ហើយចុចប៊ូតុងខាងក្រោម",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
      confirm: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryGreen,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            Get.back();
            cartController.processPayment();
          },
          child: const Text("ខ្ញុំបានបង់ប្រាក់រួចហើយ",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
      cancel: TextButton(
        onPressed: () => Get.back(),
        child: const Text("ថយក្រោយ", style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}