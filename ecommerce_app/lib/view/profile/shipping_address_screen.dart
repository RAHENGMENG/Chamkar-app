import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/view/widgets/custom_textfield.dart'; // Make sure this path is correct

class ShippingAddressScreen extends StatelessWidget {
  ShippingAddressScreen({super.key});

  final _nameController = TextEditingController(text: "Ra Hengmeng");
  final _phoneController = TextEditingController(text: "012 345 678");
  final _addressController = TextEditingController(text: "Street 2004, Sen Sok");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Shipping Address", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- CAMBODIA MAP PLACEHOLDER ---
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.grey[100],
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(Icons.map_outlined, size: 100, color: Colors.grey[300]),
                  const Positioned(
                    bottom: 20,
                    child: Text("Phnom Penh, Cambodia", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const Icon(Icons.location_on, color: Colors.red, size: 40), // Pin
                ],
              ),
            ),
            
            // --- ADDRESS FORM ---
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  CustomTextField(
                    label: "Contact Name",
                    prefixIcon: Icons.person,
                    isPassword: false,
                    controller: _nameController,
                    validator: (v) => null,
                    onChanged: (v) {},
                  ),
                  const SizedBox(height: 15),
                  CustomTextField(
                    label: "Phone Number",
                    prefixIcon: Icons.phone,
                    isPassword: false,
                    controller: _phoneController,
                    validator: (v) => null,
                    onChanged: (v) {},
                  ),
                  const SizedBox(height: 15),
                  CustomTextField(
                    label: "Address (Sangkat/Khan)",
                    prefixIcon: Icons.location_city,
                    isPassword: false,
                    controller: _addressController,
                    validator: (v) => null,
                    onChanged: (v) {},
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Save Address", style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}