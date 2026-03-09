import 'package:intl/intl.dart';

class CurrencyUtils {
  static String format(double price) {
    final formatter = NumberFormat("#,##0", "en_US");
    if (price >= 1000) {
      // បើតម្លៃធំស្រាប់ (ឧទាហរណ៍ 35000) បង្ហាញរៀលតែម្តង
      return "${formatter.format(price.toInt())} ៛"; 
    } else {
      // បើតម្លៃតូច (ឧទាហរណ៍ 1.50) គុណនឹង 4000 ទៅជារៀល
      int riel = (price * 4000).toInt();
      return "${formatter.format(riel)} ៛";
    }
  }
}