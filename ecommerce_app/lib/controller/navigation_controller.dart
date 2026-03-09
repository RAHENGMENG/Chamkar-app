import 'package:get/get.dart';

class NavigationController extends GetxController {
  // 0 = Home, 1 = Market, 2 = Wishlist, 3 = Account
  var selectedIndex = 0.obs;

  // Function សម្រាប់ប្តូរ Index
  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}