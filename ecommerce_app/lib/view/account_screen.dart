import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';

// Import screens
import 'package:ecommerce_app/view/profile/my_orders_screen.dart';
import 'package:ecommerce_app/view/profile/shipping_address_screen.dart';
import 'package:ecommerce_app/view/profile/payment_methods_screen.dart';
import 'package:ecommerce_app/view/profile/settings_screen.dart';

class AccountScreen extends StatelessWidget {
  AccountScreen({super.key});

  final AuthController authController = Get.find<AuthController>();
  final Color primaryGreen = const Color(0xFF43A047);
  final Color lightGreen = const Color(0xFFE8F5E9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8), // ផ្ទៃក្រោយពណ៌ប្រផេះស្រាល (Modern Feel)
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 20),
            _buildMenuSection(context),
            const SizedBox(height: 25),
            _buildLogoutButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- 1. PREMIUM HEADER ---
  Widget _buildProfileHeader(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Curve Background
        Container(
          height: 240,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryGreen, primaryGreen.withOpacity(0.8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: const SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 15),
                child: Text(
                  'Profile', 
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
              ),
            ),
          ),
        ),

        // Avatar & Info Box (Overlapping the Curve)
        Positioned(
          top: 100,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Column(
              children: [
                // Avatar with Edit Button
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Obx(() {
                      bool hasImage = authController.selectedImagePath.value.isNotEmpty;
                      File? imageFile = hasImage ? File(authController.selectedImagePath.value) : null;

                      return Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: primaryGreen.withOpacity(0.3), width: 2),
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: lightGreen,
                          backgroundImage: hasImage ? FileImage(imageFile!) : null,
                          child: !hasImage ? Icon(Icons.person, size: 50, color: primaryGreen) : null,
                        ),
                      );
                    }),
                    GestureDetector(
                      onTap: () => authController.pickImage(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: primaryGreen,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                
                // User Name
                Obx(() => Text(
                  authController.currentUser.value?.name ?? "Guest User",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                )),
                
                // Email / Role
                const SizedBox(height: 5),
                Obx(() => Text(
                  authController.currentUser.value?.email ?? "No Email",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                )),
              ],
            ),
          ),
        ),
        
        // Spacer to push the next content down since Positioned doesn't take space
        const SizedBox(height: 310), 
      ],
    );
  }

  // --- 2. PREMIUM MENU SECTION ---
  Widget _buildMenuSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Account Settings", 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
          ),
          const SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Column(
              children: [
                _buildMenuTile(Icons.shopping_bag_outlined, 'My Orders', () => Get.to(() => const MyOrdersScreen())),
                _buildDivider(),
                _buildMenuTile(Icons.location_on_outlined, 'Shipping Address', () => Get.to(() => ShippingAddressScreen())),
                _buildDivider(),
                _buildMenuTile(Icons.payment_outlined, 'Payment Methods', () => Get.to(() => const PaymentMethodsScreen())),
                _buildDivider(),
                _buildMenuTile(Icons.settings_outlined, 'Settings', () => Get.to(() => const SettingsScreen())),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- 3. MODERN LOGOUT BUTTON ---
  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showLogoutDialog(),
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.red.withOpacity(0.2)),
              boxShadow: [
                BoxShadow(color: Colors.red.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.logout_rounded, color: Colors.redAccent),
                const SizedBox(width: 10),
                const Text(
                  'Log Out',
                  style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---
  Widget _buildMenuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: lightGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: primaryGreen, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black87)),
      trailing: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
        child: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, indent: 65, endIndent: 20, color: Colors.grey.shade200);
  }

  // --- LOGOUT DIALOG ---
  void _showLogoutDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.logout, color: Colors.red, size: 30),
              ),
              const SizedBox(height: 20),
              const Text("Log Out", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text("Are you sure you want to log out of your account?", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      onPressed: () => Get.back(),
                      child: const Text("Cancel", style: TextStyle(color: Colors.black87)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Get.back(); // close dialog
                        authController.logout();
                      },
                      child: const Text("Yes, Log Out", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}