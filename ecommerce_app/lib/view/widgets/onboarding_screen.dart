import 'package:flutter/material.dart';
import 'package:get/get.dart'; 
// ✅ Import ទាំង SignIn និង SignUp ឱ្យច្បាស់លាស់
//import 'package:ecommerce_app/view/sign_in_screen.dart'; 
import 'package:ecommerce_app/view/sign_up_screen.dart'; 

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // ប្រើពណ៌បៃតង Chomkar ដើម្បីឱ្យត្រូវជាមួយ Theme របស់ App
  final Color primaryGreen = const Color(0xFF43A047);

  final List<OnboardingItem> _items = [
    OnboardingItem(
      title: 'Quality Product',
      description: 'Shop premium quality products from top brands worldwide.',
      image: 'assets/images/Vegetables1.png', 
    ),
    OnboardingItem(
      title: 'Easy Payment',
      description: 'Multiple payment options for your convenience and safety.',
      image: 'assets/images/ABA_PWM_icon2.png',
    ),
    OnboardingItem(
      title: 'Fast Delivery',
      description: 'Get your orders delivered to your doorstep quickly.',
      image: 'assets/images/Fast Delivery.png',
    ),
    OnboardingItem(
      title: 'ខ្មែរ ជួយ ខ្មែរ',
      description : 'ជួយ កសិករ​ខ្មែរ ជួយ គាំទ្រ ដំណាំ កូនខ្មែរ',
      image: 'assets/images/Khmer_help_khmer.png', 
    ),
  ];

  void _nextPage() {
    if (_currentPage < _items.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut, // ប្តូរទៅ easeInOut ដើម្បីឱ្យវា Smooth ជាងមុន
      );
    } else {
      // ពេលដល់ទំព័រចុងក្រោយ ឱ្យវាលោតទៅ Sign Up (ឬអ្នកអាចដាក់អោយរើស Login/Signup ក៏បាន)
      Get.offAll(() => const SignUpScreen());
    }
  }

  @override
  void dispose() {
    _pageController.dispose(); // កុំភ្លេច Dispose ដើម្បីសន្សំ Memory
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // --- ផ្នែកខាងលើ: ប៊ូតុង Skip (ជួយឱ្យអ្នកប្រើមិនបាច់អូសច្រើនដង) ---
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => Get.offAll(() => const SignUpScreen()),
                child: Text(
                  "Skip", 
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                ),
              ),
            ),

            // --- ផ្នែកកណ្តាល: រូបភាព និង អក្សរ ---
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController, 
                onPageChanged: (value) {
                  setState(() {
                    _currentPage = value; 
                  });
                },
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // រូបភាព
                        Image.asset(
                          _items[index].image, 
                          height: 280, 
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.image_not_supported, size: 100, color: Colors.grey);
                          },
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // ចំណងជើង
                        Text(
                          _items[index].title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: primaryGreen, // ដាក់ពណ៌បៃតងឱ្យស្អាត
                            fontFamily: 'Khmer', // ប្រសិនបើមាន Font ខ្មែរ
                          ),
                        ),
                        
                        const SizedBox(height: 15),
                        
                        // អត្ថបទពិពណ៌នា
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            _items[index].description,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                              fontFamily: 'Khmer', 
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // --- ផ្នែកខាងក្រោម: ចំណុច Dots និង ប៊ូតុង ---
            Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // ចំណុច Dots (Indicator)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _items.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 5),
                        height: 8,
                        // ធ្វើឱ្យ Dot វែងបន្តិចពេល Active
                        width: _currentPage == index ? 24 : 8, 
                        decoration: BoxDecoration(
                          color: _currentPage == index ? primaryGreen : Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ប៊ូតុង Next / Get Started
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: _nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen, // ប្រើពណ៌បៃតង Chomkar
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          _currentPage == _items.length - 1 ? "Get Started" : "Continue",
                          style: const TextStyle(
                            color: Colors.white, 
                            fontSize: 18, 
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingItem {
  final String image;
  final String title;
  final String description;

  OnboardingItem({
    required this.image,
    required this.title,
    required this.description,
  });
}