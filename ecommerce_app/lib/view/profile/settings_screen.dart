import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Update with your actual project path
import 'package:ecommerce_app/controller/settings_controller.dart'; 

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        children: [
          // 1. Push Notifications
          Obx(() => SwitchListTile(
            title: Text('push_notifications'.tr),
            subtitle: Text('receive_updates'.tr),
            value: controller.pushNotifications.value,
            activeColor: const Color(0xFF2E7D32),
            onChanged: (val) => controller.toggleNotifications(val),
          )),
          
          const Divider(),

          // 2. Day / Night Mode Toggle
          Obx(() => SwitchListTile(
            secondary: Icon(
              controller.isDarkMode.value ? Icons.dark_mode : Icons.light_mode,
              color: controller.isDarkMode.value ? Colors.white : Colors.orange,
            ),
            title: Text('dark_mode'.tr),
            value: controller.isDarkMode.value,
            activeColor: const Color(0xFF2E7D32),
            onChanged: (val) => controller.toggleTheme(val),
          )),

          const Divider(),

          // 3. Language Selection
          Obx(() => ListTile(
            leading: const Icon(Icons.language),
            title: Text('language'.tr),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  controller.currentLanguage.value, 
                  style: const TextStyle(color: Colors.grey)
                ),
                const SizedBox(width: 5),
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ],
            ),
            onTap: () {
              _showLanguageBottomSheet(context, controller);
            },
          )),

          const Divider(),

          // 4. Privacy Policy
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: Text('privacy_policy'.tr),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () {
              // Add code to navigate to privacy policy
            },
          ),
        ],
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context, SettingsController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        // Wrap in Obx to update checkmarks automatically
        return Obx(() => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("select_language".tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ListTile(
                title: const Text("ខ្មែរ (Khmer)"),
                trailing: controller.currentLanguage.value == 'ខ្មែរ' 
                    ? const Icon(Icons.check, color: Color(0xFF2E7D32)) 
                    : null,
                onTap: () => controller.changeLanguage('km', 'ខ្មែរ'),
              ),
              ListTile(
                title: const Text("English (US)"),
                trailing: controller.currentLanguage.value == 'English (US)' 
                    ? const Icon(Icons.check, color: Color(0xFF2E7D32)) 
                    : null,
                onTap: () => controller.changeLanguage('en', 'English (US)'),
              ),
            ],
          ),
        ));
      },
    );
  }
}