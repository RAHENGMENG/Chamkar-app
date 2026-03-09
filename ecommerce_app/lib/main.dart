import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// --- Controllers ---
import 'package:ecommerce_app/controller/auth_controller.dart';
import 'package:ecommerce_app/controller/cart_controller.dart';
import 'package:ecommerce_app/controller/shopping_controller.dart';
import 'package:ecommerce_app/controller/order_controller.dart';
import 'package:ecommerce_app/controller/wishlist_controller.dart'; // ✅ ត្រូវ Import បន្ថែម

// --- Views / Screens ---
import 'package:ecommerce_app/view/splash_screen.dart';
import 'package:ecommerce_app/view/sign_in_screen.dart';
import 'package:ecommerce_app/view/sign_up_screen.dart';
import 'package:ecommerce_app/view/main_screen.dart';
import 'package:ecommerce_app/view/admin_dashboard_screen.dart';
import 'package:ecommerce_app/view/seller_dashboard_screen.dart';
import 'package:ecommerce_app/view/checkout_screen.dart';
import 'package:ecommerce_app/view/order_success_screen.dart';

import 'package:ecommerce_app/utils/app_translations.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); 

  // --- 1. Load Saved Settings ---
  final box = GetStorage();
  bool isDarkMode = box.read('isDarkMode') ?? false;
  
  String? savedLangCode = box.read('language_code');
  Locale startLocale = savedLangCode == 'km' 
      ? const Locale('km', 'KH') 
      : const Locale('en', 'US');

  // --- 2. Register Controllers (Global State) ---
  Get.put(AuthController(), permanent: true);
  Get.put(ShoppingController(), permanent: true);
  Get.put(CartController(), permanent: true);
  Get.put(OrderController(), permanent: true); 
  Get.put(WishlistController(), permanent: true); // ✅ បន្ថែម WishlistController នៅទីនេះ!

  runApp(MyApp(
    startThemeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
    startLocale: startLocale,
  ));
}

class MyApp extends StatelessWidget {
  final ThemeMode startThemeMode;
  final Locale startLocale;

  const MyApp({
    super.key, 
    required this.startThemeMode,
    required this.startLocale,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chomkar App',
      translations: AppTranslations(),
      locale: startLocale,
      fallbackLocale: const Locale('en', 'US'),

      themeMode: startThemeMode, 
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: const Color(0xFF43A047),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF43A047),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          surfaceTintColor: Colors.transparent,
          backgroundColor: Color(0xFF1E1E1E),
          foregroundColor: Colors.white,
        ),
      ),
      
      initialRoute: '/splash', 
      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/sign_in', page: () => const SignInScreen()), 
        GetPage(name: '/sign_up', page: () => const SignUpScreen()), 
        GetPage(name: '/main', page: () => const MainScreen()),
        GetPage(name: '/admin_dashboard', page: () => const AdminDashboardScreen()), 
        GetPage(name: '/seller_dashboard', page: () => const SellerDashboardScreen()), 
        GetPage(name: '/checkout', page: () => CheckoutScreen()), 
        GetPage(name: '/order_success', page: () => const OrderSuccessScreen()),
      ],
    );
  }
}