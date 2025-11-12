import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/screens/auth/siginup_screen.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  String selectedType = 'buyer'; // default selected type

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 180),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                child: Text(
                  "Select Your Account Type",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Buyer
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedType = 'buyer';
                      });
                    },
                    child: Container(
                      width: 165,
                      height: 165,
                      decoration: BoxDecoration(
                        color: selectedType == 'buyer'
                            ? const Color(0xFF01AC66)
                            : const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'images/icons/shopping-cart.png',
                            width: 100,
                            height: 100,
                            color: selectedType == 'buyer'
                                ? Colors.white
                                : const Color(0xFFD9D9D9),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Buyer',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: selectedType == 'buyer'
                                  ? Colors.white
                                  : const Color(0xFFD9D9D9),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Seller
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedType = 'seller';
                      });
                    },
                    child: Container(
                      width: 165,
                      height: 165,
                      decoration: BoxDecoration(
                        color: selectedType == 'seller'
                            ? const Color(0xFF01AC66)
                            : const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'images/icons/investor.png',
                            width: 95,
                            height: 95,
                            color: selectedType == 'seller'
                                ? Colors.white
                                : const Color(0xFFD9D9D9),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Seller',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: selectedType == 'seller'
                                  ? Colors.white
                                  : const Color(0xFFD9D9D9),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Pass selected type to signup page if needed
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF01AC66),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
