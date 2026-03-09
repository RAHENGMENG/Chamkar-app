import 'package:get/get.dart';
import 'package:flutter/material.dart'; 
import 'package:ecommerce_app/model/order_model.dart'; 

class OrderController extends GetxController {
  var myOrders = <OrderModel>[].obs; 
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  void fetchOrders() {
    isLoading.value = true;
    
    // ទិន្នន័យសាកល្បង
    var dummyData = [
      OrderModel(
        id: '#ORD-001', 
        status: 'Processing', // ✅ ដាក់ Processing ដើម្បីតេស្តប៊ូតុង Cancel 
        totalAmount: 15.00,
        date: DateTime.now(),
        shippingAddress: 'Phnom Penh, Cambodia', 
        items: [
          OrderItemModel(
            productId: 'p1',
            name: 'ស្ពៃក្តោប', 
            image: 'assets/images/Cabbage.jpg',
            quantity: 2, 
            price: 1.50,
            subtotal: 3.00,
          ),
        ],
      ),
    ];
    
    myOrders.assignAll(dummyData);
    isLoading.value = false;
  }

  void addOrder(OrderModel newOrder) {
    myOrders.insert(0, newOrder);
    myOrders.refresh();
  }

  // ✅ មុខងារបោះបង់ការកុម្ម៉ង់ (Cancel Order)
  void cancelOrder(String orderId) {
    int index = myOrders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      // ផ្លាស់ប្តូរ Status ទៅជា Cancelled
      myOrders[index] = myOrders[index].copyWith(status: 'Cancelled');
      myOrders.refresh(); // Update UI ភ្លាមៗ
      
      Get.snackbar(
        "ជោគជ័យ", 
        "ការកុម្ម៉ង់លេខ $orderId ត្រូវបានបោះបង់រួចរាល់",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.red,
        icon: const Icon(Icons.cancel, color: Colors.red),
      );
    }
  }
}