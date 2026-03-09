import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  const CustomTextField({
    super.key,
    required this.label,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    required this.isPassword,
    required this.controller,
    required this.validator,
    required this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    // កំណត់ពណ៌ Theme សម្រាប់ Focus
    final Color primaryGreen = const Color(0xFF2E7D32);

    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword && _obscureText,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      onChanged: widget.onChanged,
      
      // --- កែសម្រួលពណ៌អក្សរនៅត្រង់នេះ ---
      style: const TextStyle(
        color: Colors.black, // ដាក់ពណ៌ខ្មៅឱ្យច្បាស់
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      cursorColor: primaryGreen, // ដាក់ Cursor ពណ៌បៃតង
      
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(
          color: Colors.grey[600], // Label ពណ៌ប្រផេះពេលមិនទាន់ចុច
          fontSize: 14,
        ),
        
        prefixIcon: Icon(
          widget.prefixIcon,
          color: Colors.grey[600],
        ),
        
        // សម្រាប់ Password (រូបភ្នែក)
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,

        // Border ធម្មតា (ពេលមិនទាន់ចុច)
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
        ),

        // Border ពេលកំពុងចុច (Focus) - ឱ្យចេញពណ៌បៃតង
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryGreen, width: 2),
        ),

        // Border ពេលមាន Error (ឧទាហរណ៍: ភ្លេចបំពេញ)
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      ),
    );
  }
}