import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';
import 'package:ecommerce_app/view/widgets/custom_textfield.dart';
import 'package:ecommerce_app/view/sign_in_screen.dart'; // ✅ Import SignIn

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _shopNameController = TextEditingController();

  final AuthController _authController = Get.find<AuthController>();

  String selectedRole = "customer";
  final List<String> roles = ["customer", "seller", "admin"];
  final Color primaryGreen = const Color.fromARGB(255, 95, 148, 97);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Create Account", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: primaryGreen)),
                const Text("Sign up to get started", style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 30),

                // --- 1. ROLE SELECTION ---
                const Text("I want to register as:", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedRole,
                      isExpanded: true,
                      items: roles.map((String role) {
                        return DropdownMenuItem<String>(
                          value: role,
                          child: Text(role.capitalizeFirst!, style: const TextStyle(fontWeight: FontWeight.w500)),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() { selectedRole = newValue!; });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // --- 2. COMMON FIELDS ---
                CustomTextField(
                  label: "Full Name", prefixIcon: Icons.person_outline, isPassword: false, controller: _nameController,
                  validator: (v) => v!.isEmpty ? "Required" : null, onChanged: (v) {},
                ),
                const SizedBox(height: 16),

                // --- 3. SELLER SPECIFIC FIELD ---
                if (selectedRole == 'seller') ...[
                  CustomTextField(
                    label: "Shop Name", prefixIcon: Icons.store_mall_directory_outlined, isPassword: false, controller: _shopNameController,
                    validator: (v) => v!.isEmpty ? "Shop Name Required" : null, onChanged: (v) {},
                  ),
                  const SizedBox(height: 16),
                ],

                CustomTextField(
                  label: "Email", prefixIcon: Icons.email_outlined, isPassword: false, controller: _emailController,
                  validator: (v) => GetUtils.isEmail(v!) ? null : "Invalid Email", onChanged: (v) {},
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  label: "Password", prefixIcon: Icons.lock_outline, isPassword: true, controller: _passwordController,
                  validator: (v) => v!.length < 4 ? "Min 4 chars" : null, onChanged: (v) {},
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  label: "Confirm Password", prefixIcon: Icons.lock_outline, isPassword: true, controller: _confirmController,
                  validator: (v) => v != _passwordController.text ? "Password mismatch" : null, onChanged: (v) {},
                ),
                
                const SizedBox(height: 30),

                // --- 4. SIGN UP BUTTON ---
                SizedBox(
                  width: double.infinity, height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _authController.registerUser(
                          name: _nameController.text.trim(),
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim(),
                          role: selectedRole,
                          shopName: selectedRole == 'seller' ? _shopNameController.text.trim() : null,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text("Sign Up", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                
                const SizedBox(height: 25),

                // --- 5. LINK TO SIGN IN ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? ", style: TextStyle(fontSize: 15)),
                    GestureDetector(
                      onTap: () => Get.offAll(() => const SignInScreen()), // ✅ លោតទៅ Sign In វិញ
                      child: Text("Sign In", style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 15)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}