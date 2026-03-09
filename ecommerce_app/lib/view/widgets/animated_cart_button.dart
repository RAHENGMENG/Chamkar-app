import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart'; // 🔥 ត្រូវការ package នេះ

class AnimatedCartButton extends StatefulWidget {
  final VoidCallback onTap;
  const AnimatedCartButton({super.key, required this.onTap});

  @override
  State<AnimatedCartButton> createState() => _AnimatedCartButtonState();
}

class _AnimatedCartButtonState extends State<AnimatedCartButton> {
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // 1. ចាប់ផ្តើម Animation
        setState(() => isAdded = true);
        
        // 2. ហៅមុខងារ Add to Cart ដើម
        widget.onTap(); 

        // 3. រង់ចាំ 1.5 វិនាទី ហើយត្រឡប់មកធម្មតាវិញ
        await Future.delayed(const Duration(milliseconds: 1500));
        if (mounted) setState(() => isAdded = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isAdded ? const Color(0xFF2E7D32) : const Color(0xFFE8F5E9), // ប្តូរពណ៌
          shape: BoxShape.circle,
          boxShadow: isAdded 
            ? [BoxShadow(color: Colors.green.withOpacity(0.4), blurRadius: 8, spreadRadius: 2)]
            : [],
        ),
        child: isAdded
            ? const Icon(Icons.check, color: Colors.white, size: 20)
                .animate().scale(duration: 400.ms, curve: Curves.elasticOut) // 🔥 រូបលោត Ping!
            : const Icon(Icons.add_shopping_cart, color: Color(0xFF2E7D32), size: 20),
      ),
    );
  }
}