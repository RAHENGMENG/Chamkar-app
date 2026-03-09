import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/navigation_controller.dart';

// --- IMPORT YOUR SCREENS ---
import 'package:ecommerce_app/view/home_screen.dart'; 
import 'package:ecommerce_app/view/market_screen.dart'; // ✅ Import File នេះត្រឹមត្រូវហើយ
import 'package:ecommerce_app/view/wishlist_screen.dart'; 
import 'package:ecommerce_app/view/account_screen.dart'; 

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navCtrl = Get.put(NavigationController());

    final List<Widget> pages = [
      HomeScreen(),         // Index 0
      MarketScreen(),       // ✅ FIX: ត្រូវហៅ MarketScreen() (ព្រោះក្នុង file shopping_screen.dart យើងដាក់ឈ្មោះ Class ថា MarketScreen)
      WishlistScreen(),     // Index 2
      AccountScreen(),      // Index 3
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      
      body: Obx(() => IndexedStack(
        index: navCtrl.selectedIndex.value,
        children: pages,
      )),

      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.15), 
                blurRadius: 15,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: navCtrl.selectedIndex.value,
            onTap: (index) => navCtrl.changeIndex(index),
            
            type: BottomNavigationBarType.fixed, 
            backgroundColor: Colors.white,
            selectedItemColor: const Color(0xFF43A047), 
            unselectedItemColor: Colors.grey[400],
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            elevation: 0,

            items: const [
              BottomNavigationBarItem(
                icon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.home_outlined)),
                activeIcon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.home)),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.storefront_outlined)),
                activeIcon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.storefront)),
                label: "Market",
              ),
              BottomNavigationBarItem(
                icon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.favorite_border)),
                activeIcon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.favorite)),
                label: "Wishlist",
              ),
              BottomNavigationBarItem(
                icon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.person_outline)),
                activeIcon: Padding(padding: EdgeInsets.only(bottom: 4), child: Icon(Icons.person)),
                label: "Account",
              ),
            ],
          ),
        ),
      ),
    );
  }
}