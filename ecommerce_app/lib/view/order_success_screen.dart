import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ កែពណ៌ Background មកជាពណ៌ស ឬ ពណ៌ប្រផេះស្រាល ដើម្បីឱ្យមើលឃើញអក្សរច្បាស់
      backgroundColor: const Color(0xFFF8F9FA), 
      body: Center(
        child: SingleChildScrollView( // ✅ ការពារកុំឱ្យ Overflow លើអេក្រង់តូច
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. Success Icon ជាមួយនឹង Animation ស្រាលៗ
                const Icon(Icons.check_circle, color: Colors.green, size: 100),
                const SizedBox(height: 20),
                
                // 2. Title & Subtitle
                const Text(
                  "ការកុម្ម៉ង់ជោគជ័យ!", 
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)
                ),
                const SizedBox(height: 10),
                const Text(
                  "សូមអរគុណ! យើងកំពុងរៀបចំការដឹកជញ្ជូនរបស់អ្នក។", 
                  textAlign: TextAlign.center, 
                  style: TextStyle(color: Colors.grey, fontSize: 16)
                ),
                
                const SizedBox(height: 40),
                
                // 3. Workflow Steps (ដាក់ក្នុង Container ដើម្បីឱ្យមានរបៀប)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [
                      _buildStep("ការកុម្ម៉ង់", true),
                      _buildStepLine(true),
                      _buildStep("បង់ប្រាក់", true),
                      _buildStepLine(true),
                      _buildStep("ដឹកជញ្ជូន", false),
                      _buildStepLine(false),
                      _buildStep("ទទួលបាន", false),
                    ],
                  ),
                ),

                const SizedBox(height: 50),
                
                // 4. Button ត្រឡប់ទៅ Home
                SizedBox(
                  width: double.infinity, // ធ្វើឱ្យប៊ូតុងពេញទទឹងងាយស្រួលចុច
                  child: ElevatedButton(
                    // ✅ ប្តូរទៅកាន់ Route ដែលអ្នកមាន (ឧទាហរណ៍៖ MainScreen)
                    onPressed: () => Get.offAllNamed('/main'), 
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white, // ✅ ប្តូរពណ៌អក្សរលើប៊ូតុងមកជាពណ៌សវិញ
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text(
                      "ត្រឡប់ទៅទំព័រដើម", 
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget សម្រាប់បង្ហាញចំណុចនីមួយៗ
  Widget _buildStep(String title, bool isActive) {
    return Row(
      children: [
        Icon(
          isActive ? Icons.check_circle : Icons.circle_outlined, 
          color: isActive ? Colors.green : Colors.grey.shade400,
          size: 24,
        ),
        const SizedBox(width: 15),
        Text(
          title, 
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey, 
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 16
          )
        ),
      ],
    );
  }

  // Widget សម្រាប់បង្ហាញខ្សែតភ្ជាប់
  Widget _buildStepLine(bool isActive) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 25,
        width: 2,
        margin: const EdgeInsets.only(left: 11), // តម្រឹមឱ្យចំកណ្តាល Icon
        color: isActive ? Colors.green : Colors.grey.shade300,
      ),
    );
  }
}