import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';
//import 'package:ecommerce_app/view/sign_in_screen.dart'; 
import 'package:ecommerce_app/view/sign_up_screen.dart'; 

class TonlesapProfileScreen extends StatelessWidget {
  TonlesapProfileScreen({super.key});

  final AuthController authController = Get.find<AuthController>();

  // 🔥 កំណត់ពណ៌ឱ្យដូចរូបភាពដើម (Tonlesap Green Style)
  final Color primaryGreen = const Color(0xFF8BC34A); // បៃតងខ្ចី
  final Color darkGreen = const Color(0xFF558B2F);    // បៃតងចាស់
  final Color textGreen = const Color(0xFF689F38);    // ពណ៌អក្សរឈ្មោះ

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      // 1. APP BAR (ផ្នែកខាងលើពណ៌បៃតង)
      appBar: AppBar(
        backgroundColor: primaryGreen,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "ប្រវត្តិរូប", // "Profile" in Khmer
          style: TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold, 
            fontSize: 22,
            fontFamily: "KhmerOSBattambang" // ដាក់ Font ខ្មែរបើមាន
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            // 2. HEADER INFO (ឈ្មោះ និង លេខសម្គាល់)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // បង្ហាញឈ្មោះ User ពិត
                        Obx(() => Text(
                          authController.currentUser.value?.name ?? "Ra Hengmeng",
                          style: TextStyle(
                            fontSize: 24, 
                            fontWeight: FontWeight.bold,
                            color: textGreen, // ពណ៌បៃតង
                          ),
                        )),
                        const SizedBox(width: 8),
                        Icon(Icons.edit, size: 20, color: Colors.grey[600]), // រូបខ្មៅដៃ
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "លេខសម្គាល់ : 749301531",
                      style: TextStyle(
                        fontSize: 16,
                        color: primaryGreen, // លេខពណ៌បៃតងខ្ចី
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                // រូប Profile ខាងស្តាំ (Circle Avatar)
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xFFEEEEEE),
                    child: Icon(Icons.person, size: 40, color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // 3. QR CODE SECTION
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                 
                  child: Image.asset(
                    "assets/images/qr_code.png", 
                    height: 180,
                    width: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.qr_code_2, size: 150, color: Colors.black),
                  ),
                ),
                const SizedBox(height: 10),
                const Text("0712179684", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),

            const SizedBox(height: 30),

            // 4. LIST ITEMS (ព័ត៌មានលម្អិត)
            // ខ្ញុំប្រើ Function _buildItem ដើម្បីកុំឱ្យសរសេរកូដដដែលៗ
            _buildItem(Icons.person, "ជ្រើសរើសភេទ"),
            _buildItem(Icons.calendar_month_outlined, "បញ្ចូលឆ្នាំកំណើត"),
            _buildItem(Icons.location_on, "កណ្តាល, ស្អាង, ត្រើយស្លា, ព្រែកបាឡាត"),
            _buildItem(Icons.groups, "ចំណាប់អារម្មណ៍"),
            _buildItem(Icons.badge_outlined, "សមាជិកគម្រោង"),
            _buildItem(Icons.image_outlined, "រូបគណនី"),

            const SizedBox(height: 30),

            // 5. BUTTON LOGOUT (ប៊ូតុងចេញ)
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen, // ពណ៌បៃតង
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                onPressed: () {
                  authController.logout();
                  Get.offAll(() => const SignUpScreen()); // ឥឡូវវានឹងស្គាល់ហើយ
                },
                child: const Text(
                  "ចេញ", // "Logout"
                  style: TextStyle(
                    fontSize: 20, 
                    fontWeight: FontWeight.bold, 
                    color: Colors.white
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // 🔥 Helper Widget: សម្រាប់បង្កើតជួរនីមួយៗឱ្យស្អាតដូចគ្នា
  Widget _buildItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // ឱ្យអក្សរវែងៗចាប់ផ្តើមពីលើ
        children: [
          Icon(icon, color: primaryGreen, size: 28), // Icon ពណ៌បៃតង
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.3, // គម្លាតបន្ទាត់
              ),
            ),
          ),
        ],
      ),
    );
  }
}