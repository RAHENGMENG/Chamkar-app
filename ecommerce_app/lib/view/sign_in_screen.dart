import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';
import 'package:ecommerce_app/view/sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthController _authController = Get.find<AuthController>();

  // អញ្ញាតសម្រាប់បិទ/បើកភ្នែក Password
  bool _isPasswordVisible = false;

  // ពណ៌តំណាងកម្មវិធី Chomkar
  final Color primaryGreen = const Color(0xFF43A047); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              
              // --- 1. App Logo & Header (រចនាបែបទំនើប) ---
              Center(
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: primaryGreen.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.eco_rounded, size: 80, color: primaryGreen), // ឡូហ្គោស្លឹកឈើ/ចំការ
                ),
              ),
              const SizedBox(height: 30),
              
              const Text(
                "សូមស្វាគមន៍មកកាន់",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
              ),
              Text(
                "ចំការ (Chomkar)",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: primaryGreen),
              ),
              const SizedBox(height: 10),
              const Text(
                "សូមបញ្ចូលគណនីរបស់អ្នកដើម្បីបន្ត",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 40),
              
              // --- 2. Email Field ---
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "អុីមែល (Email)",
                  labelStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.email_outlined, color: primaryGreen),
                  filled: true,
                  fillColor: Colors.grey[100], // ពណ៌ផ្ទៃខាងក្នុង
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20), 
                    borderSide: BorderSide(color: primaryGreen, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // --- 3. Password Field ---
              TextField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible, // លាក់/បង្ហាញ Password
                decoration: InputDecoration(
                  labelText: "ពាក្យសម្ងាត់ (Password)",
                  labelStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.lock_outline, color: primaryGreen),
                  // ប៊ូតុងភ្នែកសម្រាប់ចុចមើល Password
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20), 
                    borderSide: BorderSide(color: primaryGreen, width: 2),
                  ),
                ),
              ),
              
              // ភ្លេចពាក្យសម្ងាត់ (Forgot Password)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {}, // ដាក់ Logic ក្រោយពេលត្រូវការ
                  child: Text("ភ្លេចពាក្យសម្ងាត់?", style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
              
              // --- 4. Login Button ---
              SizedBox(
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    String email = _emailController.text.trim();
                    String password = _passwordController.text.trim();

                    if (email.isEmpty || password.isEmpty) {
                      Get.snackbar("បម្រាម", "សូមបញ្ចូលអុីមែល និង ពាក្យសម្ងាត់!", 
                        backgroundColor: Colors.orange, colorText: Colors.white);
                      return;
                    }

                    // ✅ លក្ខខណ្ឌកំហិត (Hardcoded Logic)
                    if (email == "menge10@gmail.com" && password == "12121212") {
                      // ចូលបានជោគជ័យ
                      Get.snackbar(
                        "ជោគជ័យ", "ចូលគណនីបានសម្រេច!", 
                        backgroundColor: Colors.green, colorText: Colors.white,
                        snackPosition: SnackPosition.TOP
                      );
                      
                      // ហៅ AuthController ឱ្យធ្វើការ (វាគួរតែបញ្ជូនទៅ MainScreen)
                      _authController.login(email, password); 
                      
                    } else {
                      // ចូលមិនបានទេ បើខុសពីហ្នឹង
                      Get.snackbar(
                        "បរាជ័យ", "អុីមែល ឬ ពាក្យសម្ងាត់មិនត្រឹមត្រូវទេ!", 
                        backgroundColor: Colors.redAccent, colorText: Colors.white,
                        snackPosition: SnackPosition.TOP
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    elevation: 5,
                    shadowColor: primaryGreen.withOpacity(0.4),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text("ចូលគណនី (Sign In)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // --- 5. Link to Sign Up ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("មិនទាន់មានគណនីមែនទេ? ", style: TextStyle(fontSize: 15, color: Colors.grey)),
                  GestureDetector(
                    onTap: () => Get.to(() => const SignUpScreen()), 
                    child: Text("ចុះឈ្មោះទីនេះ", style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}