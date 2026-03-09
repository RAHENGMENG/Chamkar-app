import 'package:get/get.dart';

class CategoryController extends GetxController {
  // បញ្ជីឈ្មោះ Category ទាំងអស់
  final List<String> categories = ['All', 'Vegetables', 'Fruits', 'Meat'];

  // Variable សម្រាប់ចងចាំថា Category មួយណាដែលកំពុងត្រូវបានជ្រើសរើស (Default គឺ 'All')
  var selectedCategory = 'All'.obs;

  // Function សម្រាប់ផ្លាស់ប្តូរ Category ពេលចុច
  void changeCategory(String category) {
    selectedCategory.value = category;
    
    // 💡 កន្លែងនេះអ្នកអាចសរសេរកូដបន្ថែម ដើម្បីទាញយកទិន្នន័យទំនិញ តាម Category នីមួយៗបាន 
    // ឧទាហរណ៍៖ fetchProductsByCategory(category);
  }
}