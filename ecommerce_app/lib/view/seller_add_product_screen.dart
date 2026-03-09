import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ecommerce_app/controller/shopping_controller.dart';
import 'package:ecommerce_app/controller/auth_controller.dart';

class SellerAddProductScreen extends StatefulWidget {
  const SellerAddProductScreen({super.key});

  @override
  State<SellerAddProductScreen> createState() => _SellerAddProductScreenState();
}

class _SellerAddProductScreenState extends State<SellerAddProductScreen> {
  // Controllers
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController(); // ✅ បន្ថែមប្រអប់ចំនួន
  final _descCtrl = TextEditingController(); // ✅ បន្ថែមបរិយាយ

  // Dropdown Values
  String _selectedCategory = "Vegetables";
  final List<String> _categories = ["Vegetables", "Fruits", "Meat"];
  
  String _selectedUnit = "Kg"; // ✅ បន្ថែមខ្នាត
  final List<String> _units = ["Kg", "g", "Pcs", "Pack"];

  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  final ShoppingController shoppingController = Get.find<ShoppingController>();
  final AuthController authController = Get.find<AuthController>();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) setState(() => _pickedImage = File(image.path));
  }

  void _submitProduct() async {
    // 1. Validation
    if (_nameCtrl.text.isEmpty || _priceCtrl.text.isEmpty || _qtyCtrl.text.isEmpty || _pickedImage == null) {
      Get.snackbar("ខ្វះទិន្នន័យ", "សូមបំពេញព័ត៌មានឱ្យបានគ្រប់គ្រាន់ និងដាក់រូបភាព", backgroundColor: Colors.red, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
      return;
    }

    setState(() => _isLoading = true);

    // Simulate Network Delay (ដូចគម្រោងពិត)
    await Future.delayed(const Duration(seconds: 2));

    // 2. Create Product Map
    Map<String, dynamic> newProduct = {
      "id": DateTime.now().millisecondsSinceEpoch,
      "name": _nameCtrl.text,
      "price": double.tryParse(_priceCtrl.text) ?? 0.0,
      "quantity": int.tryParse(_qtyCtrl.text) ?? 1, // ✅ ចំនួន
      "unit": _selectedUnit, // ✅ ខ្នាត (Kg)
      "description": _descCtrl.text,
      "image": _pickedImage!.path, // រូបភាពពីទូរស័ព្ទ
      "category": _selectedCategory,
      "isFavorite": false.obs,
      "isApproved": false, // ⚠️ សំខាន់៖ ដាក់ False ដើម្បីឱ្យ Admin Approve សិន
      "seller": authController.currentUser.value?.shopName ?? "My Shop",
      "date": DateTime.now().toIso8601String(),
    };

    // 3. Add to Controller
    shoppingController.allProducts.add(newProduct);
    shoppingController.allProducts.refresh(); // Update UI

    setState(() => _isLoading = false);

    // 4. Success & Back
    Get.back();
    Get.dialog(
      AlertDialog(
        title: const Icon(Icons.check_circle, color: Colors.green, size: 50),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("ដាក់ស្នើជោគជ័យ!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 10),
            Text("ទំនិញរបស់អ្នកត្រូវបានបញ្ជូនទៅ Admin ដើម្បីត្រួតពិនិត្យ។ វានឹងបង្ហាញលើ Market បន្ទាប់ពីការអនុម័ត។", textAlign: TextAlign.center),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("បិទ"))
        ],
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("ដាក់លក់ទំនិញថ្មី", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black), onPressed: () => Get.back()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Uploader
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180, 
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100], 
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.3), style: BorderStyle.solid),
                ),
                child: _pickedImage != null 
                    ? ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.file(_pickedImage!, fit: BoxFit.cover)) 
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_a_photo, size: 40, color: Colors.grey[400]),
                          const SizedBox(height: 10),
                          Text("ចុចដើម្បីដាក់រូបភាព", style: TextStyle(color: Colors.grey[500])),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 25),

            // Form Fields
            _buildLabel("ឈ្មោះទំនិញ"),
            _buildTextField(_nameCtrl, "ឧ. ស្ពៃក្តោប"),
            
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("តម្លៃ (រៀល)"),
                      _buildTextField(_priceCtrl, "4000", isNumber: true),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("ប្រភេទ"),
                      _buildDropdown(_selectedCategory, _categories, (val) => setState(() => _selectedCategory = val!)),
                    ],
                  ),
                ),
              ],
            ),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("ចំនួនក្នុងស្តុក"),
                      _buildTextField(_qtyCtrl, "100", isNumber: true),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("ខ្នាត (Unit)"),
                      _buildDropdown(_selectedUnit, _units, (val) => setState(() => _selectedUnit = val!)),
                    ],
                  ),
                ),
              ],
            ),

            _buildLabel("ការបរិយាយ (Description)"),
            _buildTextField(_descCtrl, "បរិយាយពីគុណភាពទំនិញ...", maxLines: 3),

            const SizedBox(height: 30),
            
            // Submit Button
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _submitProduct, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE65100),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                  shadowColor: const Color(0xFFE65100).withValues(alpha: 0.4),
                ),
                child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("ដាក់លក់ឥឡូវនេះ (Submit)", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 15),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String hint, {bool isNumber = false, int maxLines = 1}) {
    return TextField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        filled: true,
        fillColor: Colors.grey[50],
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.2))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE65100))),
      ),
    );
  }

  Widget _buildDropdown(String value, List<String> items, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[50],
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.2))),
      ),
    );
  }
}