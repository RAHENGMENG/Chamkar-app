import 'package:flutter/material.dart';
import 'product_card.dart'; // កុំភ្លេច Import

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    
    // បង្កើត List ទិន្នន័យបន្លែ (Mock Data)
    final List<Map<String, String>> veggies = [
      {"name": "ស្ពៃក្ដោប (Cabbage)", "price": "3,000៛", "img": "assets/images/cabbage.png"},
      {"name": "ប៉េងប៉ោះ (Tomato)", "price": "2,500៛", "img": "assets/images/tomato.png"},
      {"name": "ត្រសក់ (Cucumber)", "price": "1,500៛", "img": "assets/images/cucumber.png"},
      {"name": "ការ៉ុត (Carrot)", "price": "4,000៛", "img": ""}, // អត់រូប នឹងចេញ Icon
      {"name": "ខាត់ណា (Kale)", "price": "5,500៛", "img": ""},
      {"name": "ម្ទេស (Chili)", "price": "2,000៛", "img": ""},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(15), // ទុកគម្លាតពីគែមអេក្រង់
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75, // កាតរាងទ្រវែងបន្តិច ទើបស្អាត
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: veggies.length,
      itemBuilder: (context, index) {
        return ProductCard(
          name: veggies[index]['name']!,
          price: veggies[index]['price']!,
          imagePath: veggies[index]['img']!,
        );
      },
    );
  }
}