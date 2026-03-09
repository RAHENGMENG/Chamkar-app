import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';

import 'package:ecommerce_app/view/admin_dashboard_screen.dart'; 
import 'package:ecommerce_app/view/seller_dashboard_screen.dart';
import 'package:ecommerce_app/view/main_screen.dart';
import 'package:ecommerce_app/view/sign_in_screen.dart'; 
import 'package:ecommerce_app/view/sign_up_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateNext();
  }

  void _navigateNext() async {
    await Future.delayed(const Duration(seconds: 2));
    
    try {
      final auth = Get.find<AuthController>();
      
      if (auth.isLoggedIn.value) {
        // Check Role
        String role = auth.currentUser.value?.role ?? 'customer';
        
        if (role == 'admin') {
           Get.offAll(() => const AdminDashboardScreen()); 
        } else if (role == 'seller') {
           Get.offAll(() => const SellerDashboardScreen());
        } else {
           Get.offAll(() => const MainScreen());
        }
      } else {
        Get.offAll(() => const SignInScreen());
      }
    } catch (e) {
      // ✅ ឥឡូវវានឹងស្គាល់ SignUpScreen ហើយ
      Get.offAll(() => const SignUpScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF43A047),
      body: Center(child: CircularProgressIndicator(color: Colors.white)),
    );
  }
}