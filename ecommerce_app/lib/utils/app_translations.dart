// Location: lib/utils/app_translations.dart

import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        // =========================================================
        // ----------------- ENGLISH (US) --------------------------
        // =========================================================
        'en_US': {
          // --- Common / General ---
          'save': 'Save',
          'cancel': 'Cancel',
          'yes': 'Yes',
          'no': 'No',
          'success': 'Success',
          'error': 'Error',
          'loading': 'Loading...',
          'continue': 'Continue',

          // --- Authentication (Sign In / Sign Up) ---
          'welcome_back': 'Welcome Back!',
          'create_account': 'Create Account',
          'email': 'Email Address',
          'password': 'Password',
          'confirm_password': 'Confirm Password',
          'full_name': 'Full Name',
          'phone_number': 'Phone Number',
          'login': 'Login',
          'register': 'Register',
          'forgot_password': 'Forgot Password?',
          'dont_have_account': 'Don\'t have an account?',
          'already_have_account': 'Already have an account?',

          // --- Market / Home Screen ---
          'marketplace': 'Marketplace',
          'search_products': 'Search products...',
          'categories': 'Categories',
          'vegetables': 'Vegetables',
          'fruits': 'Fruits',
          'meat': 'Meat',
          'popular_items': 'Popular Items',
          'no_products': 'No products available',
          'items': 'items',

          // --- Product Details ---
          'product_details': 'Product Details',
          'description': 'Description',
          'price': 'Price',
          'quantity': 'Quantity',
          'add_to_cart': 'Add to Cart',
          'buy_now': 'Buy Now',
          'out_of_stock': 'Out of Stock',

          // --- Cart & Checkout ---
          'my_cart': 'My Cart',
          'empty_cart': 'Your cart is empty',
          'subtotal': 'Subtotal',
          'delivery_fee': 'Delivery Fee',
          'total': 'Total',
          'checkout': 'Checkout',
          'place_order': 'Place Order',
          'payment_method': 'Payment Method',
          'cash_on_delivery': 'Cash on Delivery',
          'confirm_order': 'Confirm Order',

          // --- Order Success Screen ---
          'order_success_title': 'Order Successful!',
          'order_success_msg': 'Thank you for your purchase. Your order is being processed.',
          'order_id': 'Order ID',
          'back_home': 'Back to Home',
          'track_order': 'Track Order',

          // --- Account Screen ---
          'my_profile': 'My Profile',
          'my_orders': 'My Orders',
          'shipping_address': 'Shipping Address',
          'payment_methods': 'Payment Methods',
          'log_out': 'Log Out',

          // --- My Orders Screen ---
          'order_list': 'Order List',
          'no_data': 'No Data',
          'all': 'All',
          'pending': 'Pending',
          'processing': 'Processing',
          'shipping': 'Shipping',
          'completed': 'Completed',
          'cancelled': 'Cancelled',

          // --- Settings Screen ---
          'settings': 'Settings',
          'push_notifications': 'Push Notifications',
          'receive_updates': 'Receive updates on your order status',
          'dark_mode': 'Dark Mode',
          'language': 'Language',
          'select_language': 'Select Language',
          'privacy_policy': 'Privacy Policy',
          'terms_conditions': 'Terms & Conditions',

          // --- Admin / Seller Dashboard ---
          'dashboard': 'Dashboard',
          'manage_products': 'Manage Products',
          'manage_orders': 'Manage Orders',
          'add_new_product': 'Add New Product',
          'total_sales': 'Total Sales',
          'total_orders': 'Total Orders',
        },

        // =========================================================
        // ----------------- KHMER (CAMBODIA) ----------------------
        // =========================================================
        'km_KH': {
          // --- Common / General ---
          'save': 'រក្សាទុក',
          'cancel': 'បោះបង់',
          'yes': 'បាទ/ចាស',
          'no': 'ទេ',
          'success': 'ជោគជ័យ',
          'error': 'មានបញ្ហា',
          'loading': 'កំពុងផ្ទុក...',
          'continue': 'បន្ត',

          // --- Authentication (Sign In / Sign Up) ---
          'welcome_back': 'សូមស្វាគមន៍មកកាន់គណនីរបស់អ្នក!',
          'create_account': 'បង្កើតគណនី',
          'email': 'អុីមែល',
          'password': 'ពាក្យសម្ងាត់',
          'confirm_password': 'បញ្ជាក់ពាក្យសម្ងាត់',
          'full_name': 'ឈ្មោះ​ពេញ',
          'phone_number': 'លេខទូរស័ព្ទ',
          'login': 'ចូលគណនី',
          'register': 'ចុះឈ្មោះ',
          'forgot_password': 'ភ្លេចពាក្យសម្ងាត់មែនទេ?',
          'dont_have_account': 'មិនទាន់មានគណនីមែនទេ?',
          'already_have_account': 'មានគណនីរួចហើយ?',

          // --- Market / Home Screen ---
          'marketplace': 'ផ្សារទំនិញ',
          'search_products': 'ស្វែងរកផលិតផល...',
          'categories': 'ប្រភេទទំនិញ',
          'vegetables': 'បន្លែ',
          'fruits': 'ផ្លែឈើ',
          'meat': 'សាច់',
          'popular_items': 'ទំនិញពេញនិយម',
          'no_products': 'មិនមានផលិតផលទេ',
          'items': 'មុខ',

          // --- Product Details ---
          'product_details': 'ព័ត៌មានលម្អិត',
          'description': 'ការពិពណ៌នា',
          'price': 'តម្លៃ',
          'quantity': 'បរិមាណ',
          'add_to_cart': 'បន្ថែមចូលកន្ត្រក',
          'buy_now': 'ទិញឥឡូវនេះ',
          'out_of_stock': 'អស់ពីស្តុក',

          // --- Cart & Checkout ---
          'my_cart': 'កន្ត្រករបស់ខ្ញុំ',
          'empty_cart': 'កន្ត្រកទំនិញរបស់អ្នកទទេ',
          'subtotal': 'សរុបរង',
          'delivery_fee': 'តម្លៃដឹកជញ្ជូន',
          'total': 'សរុប',
          'checkout': 'ទូទាត់ប្រាក់',
          'place_order': 'បញ្ជាក់ការកម្ម៉ង់',
          'payment_method': 'វិធីសាស្ត្រទូទាត់',
          'cash_on_delivery': 'បង់ប្រាក់ពេលទទួលឥវ៉ាន់',
          'confirm_order': 'យល់ព្រមកម្ម៉ង់',

          // --- Order Success Screen ---
          'order_success_title': 'ការកម្ម៉ង់ជោគជ័យ!',
          'order_success_msg': 'សូមអរគុណសម្រាប់ការបញ្ជាទិញ។ ការកម្ម៉ង់របស់អ្នកកំពុងត្រូវបានរៀបចំ។',
          'order_id': 'លេខកូដកម្ម៉ង់',
          'back_home': 'ត្រឡប់ទៅទំព័រដើម',
          'track_order': 'តាមដានការកម្ម៉ង់',

          // --- Account Screen ---
          'my_profile': 'គណនីរបស់ខ្ញុំ',
          'my_orders': 'ការកម្ម៉ង់របស់ខ្ញុំ',
          'shipping_address': 'អាសយដ្ឋានដឹកជញ្ជូន',
          'payment_methods': 'វិធីសាស្ត្រទូទាត់',
          'log_out': 'ចាកចេញ',

          // --- My Orders Screen ---
          'order_list': 'បញ្ជីនៃការកម្ម៉ង់',
          'no_data': 'មិនមានទិន្នន័យ',
          'all': 'ទាំងអស់',
          'pending': 'រង់ចាំការបញ្ជាក់',
          'processing': 'កំពុងរៀបចំ',
          'shipping': 'កំពុងដឹកជញ្ជូន',
          'completed': 'រួចរាល់',
          'cancelled': 'បានបោះបង់',

          // --- Settings Screen ---
          'settings': 'ការកំណត់',
          'push_notifications': 'សារជូនដំណឹង',
          'receive_updates': 'ទទួលបានព័ត៌មានថ្មីៗពីការបញ្ជាទិញរបស់អ្នក',
          'dark_mode': 'មុខងារងងឹត',
          'language': 'ភាសា',
          'select_language': 'ជ្រើសរើសភាសា',
          'privacy_policy': 'គោលការណ៍ឯកជនភាព',
          'terms_conditions': 'លក្ខខណ្ឌប្រើប្រាស់',

          // --- Admin / Seller Dashboard ---
          'dashboard': 'ផ្ទាំងគ្រប់គ្រង',
          'manage_products': 'គ្រប់គ្រងផលិតផល',
          'manage_orders': 'គ្រប់គ្រងការកម្ម៉ង់',
          'add_new_product': 'បន្ថែមផលិតផលថ្មី',
          'total_sales': 'ការលក់សរុប',
          'total_orders': 'ការកម្ម៉ង់សរុប',
        }
      };
}