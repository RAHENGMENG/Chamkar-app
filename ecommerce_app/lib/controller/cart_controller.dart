import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/view/order_success_screen.dart'; 
import 'package:ecommerce_app/controller/order_controller.dart'; 
import 'package:ecommerce_app/model/order_model.dart';           

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[].obs;
  var totalPrice = 0.0.obs;
  var selectedPaymentMethod = "ABA Bank".obs; 

  // បន្ថែមទំនិញចូលកន្ត្រក
  void addToCart(String name, double price, String image) {
    var existingItem = cartItems.firstWhereOrNull((item) => item["name"] == name);
    if (existingItem != null) {
      existingItem["qty"] += 1;
      cartItems.refresh(); 
    } else {
      cartItems.add({"name": name, "price": price, "image": image, "qty": 1});
    }
    calculateTotal();
    Get.snackbar(
      "បន្ថែមជោគជ័យ", 
      "$name ចូលក្នុងកន្ត្រក", 
      snackPosition: SnackPosition.TOP, 
      duration: const Duration(seconds: 1),
      backgroundColor: Colors.green.withOpacity(0.1),
    );
  }

  // គណនាតម្លៃសរុប
  void calculateTotal() {
    totalPrice.value = cartItems.fold(0, (sum, item) => sum + (item["price"] * item["qty"]));
  }

  // សម្អាតកន្ត្រក (Clean Data)
  void clearCart() {
    cartItems.clear();
    totalPrice.value = 0.0;
    update(); 
  }

  // មុខងារបង់ប្រាក់ 
  void processPayment() async {
    if (cartItems.isEmpty) {
      Get.snackbar("កំហុស", "កន្ត្រករបស់អ្នកទទេស្អាត", backgroundColor: Colors.red.withOpacity(0.1));
      return;
    }

    // ១. បង្ហាញ Loading Dialog
    Get.dialog(
      const Center(child: CircularProgressIndicator(color: Color(0xFF43A047))), 
      barrierDismissible: false
    );
    
    // Simulate Server processing (2 វិនាទី)
    await Future.delayed(const Duration(seconds: 2)); 
    
    try {
      // ២. ✅ ហៅ OrderController ដើម្បីត្រៀមបញ្ជូនទិន្នន័យ
      // (ត្រូវប្រាកដថាបាន Get.put(OrderController()) ក្នុង main.dart រួចហើយ)
      final orderController = Get.find<OrderController>();

      // ៣. បម្លែងទំនិញក្នុង Cart ទៅជា List<OrderItemModel>
      List<OrderItemModel> orderItems = cartItems.map((item) {
        return OrderItemModel(
          productId: DateTime.now().millisecondsSinceEpoch.toString(), // Fake ID
          name: item['name'],
          image: item['image'],
          price: (item['price'] as num).toDouble(), // Ensure double
          quantity: item['qty'],
          subtotal: (item['price'] * item['qty']).toDouble(),
        );
      }).toList();

      // ៤. បង្កើត Object Order ថ្មី
      final newOrder = OrderModel(
        id: "#ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}", // Random ID
        date: DateTime.now(),
        status: "Processing", // 📦 Status ចាប់ផ្តើម
        totalAmount: totalPrice.value,
        shippingAddress: "Ra hengmeng, Phnom Penh", 
        items: orderItems,
        paymentMethod: selectedPaymentMethod.value,
      );

      // ៥. ✅ បញ្ជូន Order ទៅ List (Update UI ភ្លាមៗ)
      orderController.addOrder(newOrder);

      // ៦. បិទ Loading
      if (Get.isDialogOpen!) Get.back();

      // ៧. សម្អាតកន្ត្រក (Logic សំខាន់ដូច Real Project)
      clearCart(); 

      // ៨. ទៅកាន់ទំព័រជោគជ័យ
      Get.off(() => const OrderSuccessScreen()); 
      
    } catch (e) {
      if (Get.isDialogOpen!) Get.back();
      print("Error processing payment: $e");
      Get.snackbar("Error", "មានបញ្ហាក្នុងការបង្កើត Order");
    }
  }
}