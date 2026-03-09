//import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ecommerce_app/model/user_model.dart';
import 'package:ecommerce_app/view/sign_up_screen.dart'; 
import 'package:ecommerce_app/view/admin_dashboard_screen.dart'; 
import 'package:ecommerce_app/view/seller_dashboard_screen.dart'; 
import 'package:ecommerce_app/view/main_screen.dart'; 

class AuthController extends GetxController {
  final _storage = GetStorage();
  
  // Database សប្បនិម្មិត (Mock Database)
  var users = <UserModel>[].obs; 
  
  final Rxn<UserModel> currentUser = Rxn<UserModel>(); 
  final RxBool isLoggedIn = false.obs;
  
  final RxString selectedImagePath = ''.obs;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _createDefaultAccounts(); 
    _restoreSession(); 
  }

  // --- 1. REGISTER LOGIC ---
  Future<void> registerUser({
    required String name, 
    required String email, 
    required String password, 
    required String role, 
    String? shopName, 
  }) async {
    try {
      var existingUser = users.firstWhereOrNull((u) => u.email == email);
      if (existingUser != null) {
        Get.snackbar("បរាជ័យ", "អុីមែលនេះត្រូវបានចុះឈ្មោះរួចហើយ", backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }

      String finalRole = role.toLowerCase();
      String? finalShopName = shopName;
      if (finalRole == 'seller' && (shopName == null || shopName.isEmpty)) {
        finalShopName = "ហាងរបស់ $name"; 
      }

      UserModel newUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        password: password,
        role: finalRole, 
        isApproved: true,
        shopName: finalRole == 'seller' ? finalShopName : null, 
      );

      users.add(newUser);
      currentUser.value = newUser;
      
      _setLoginSuccess(newUser);
      
      Get.snackbar("ជោគជ័យ", "សូមស្វាគមន៍មកកាន់កម្មវិធី!", backgroundColor: const Color(0xFF43A047), colorText: Colors.white);

    } catch (e) {
      Get.snackbar("Error", "មានបញ្ហា: $e");
    }
  }

  // --- 2. LOGIN LOGIC ---
  void login(String email, String password) {
    var user = users.firstWhereOrNull((u) => u.email == email && u.password == password); 
    
    if (user != null) {
      currentUser.value = user;
      _setLoginSuccess(user);
    } else {
      Get.snackbar("បរាជ័យ", "អុីមែល ឬលេខសម្ងាត់មិនត្រឹមត្រូវ", backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  // --- 3. ROLE BASED NAVIGATION (បែងចែកសិទ្ធិ) ---
  void _setLoginSuccess(UserModel user) {
    isLoggedIn.value = true;
    _storage.write('isLoggedIn', true);
    _storage.write('loggedInEmail', user.email);

    switch (user.role.toLowerCase()) {
      case 'admin':
        Get.offAll(() => const AdminDashboardScreen());
        break;
      case 'seller':
        Get.offAll(() => const SellerDashboardScreen());
        break;
      case 'customer':
      default:
        Get.offAll(() => const MainScreen()); 
        break;
    }
  }

  // --- 4. LOGOUT ---
  void logout() {
    isLoggedIn.value = false;
    currentUser.value = null;
    selectedImagePath.value = ''; 
    
    _storage.remove('isLoggedIn');
    _storage.remove('loggedInEmail');

    Get.offAll(() => const SignUpScreen()); 
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (image != null) {
      selectedImagePath.value = image.path;
      _storage.write('profileImagePath', image.path);
    }
  }

  // --- 5. DEFAULT DATA (សម្រាប់ Test) ---
  void _createDefaultAccounts() {
    if (users.isEmpty) {
      users.add(UserModel(id: '1', name: 'Admin Ra', email: 'admin@test.com', password: '123', role: 'admin', isApproved: true));
      users.add(UserModel(id: '2', name: 'Sok Dara', email: 'user@test.com', password: '123', role: 'customer', isApproved: true));
      users.add(UserModel(id: '3', name: 'Pov Seller', email: 'seller@test.com', password: '123', role: 'seller', isApproved: true, shopName: "Pov Organic Shop"));
    }
  }

  void _restoreSession() {
    String? savedEmail = _storage.read('loggedInEmail');
    if (savedEmail != null) {
      var user = users.firstWhereOrNull((u) => u.email == savedEmail);
      if (user != null) {
        currentUser.value = user;
        isLoggedIn.value = true;
        selectedImagePath.value = _storage.read('profileImagePath') ?? '';
      }
    }
  }
}