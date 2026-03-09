import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String imagePath; // ទទួលយក path របស់រូបភាព

  const ProductCard({
    super.key,
    required this.name,      // តម្រូវឱ្យដាក់ឈ្មោះ
    required this.price,     // តម្រូវឱ្យដាក់តម្លៃ
    this.imagePath = "",     // បើមិនដាក់ វានឹងចេញ Icon ជំនួស
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // ជ្រុងមូលស្អាត (តាមកូដអ្នក)
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ផ្នែករូបភាព (Image Section)
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: ClipRRect( // កាត់រូបភាពឱ្យមូលតាមជ្រុង
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: imagePath.isNotEmpty
                        ? Image.asset(
                            imagePath,
                            fit: BoxFit.cover, // ពន្លាតរូបភាពឱ្យពេញស្អាត
                          )
                        : Center(
                            child: Icon(Icons.eco, size: 50, color: Colors.green.shade300),
                          ),
                  ),
                ),
                // ប៊ូតុង Favorite
                Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 15,
                    child: Icon(Icons.favorite_border, size: 18, color: Colors.red.shade400),
                  ),
                ),
              ],
            ),
          ),
          
          // ផ្នែកព័ត៌មាន (Product Info)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // បើឈ្មោះវែងពេក ដាក់ ...
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    // fontFamily: 'KhmerOS', // ដាក់ចូលវិញបើមាន Font
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green, 
                        fontSize: 14,
                      ),
                    ),
                    // ប៊ូតុង ADD
                    Container(
                      padding: const EdgeInsets.all(6), // ថែម padding បន្តិចឱ្យស្អាត
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}