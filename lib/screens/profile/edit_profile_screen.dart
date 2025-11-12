import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/screens/home/main_home_screen.dart';
import 'package:grocery_shopping_app_new/screens/profile/edit_profile_screen.dart';
import 'package:grocery_shopping_app_new/widgets/build_profile_form_field.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_appbar.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BuildWidgetAppbar(
        title: "Profile",
        onBack: () {
          Navigator.pop(context);
        },
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 30),

          // Profile avatar with camera icon
          Stack(
            alignment: Alignment.center,
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage("images/account/1.jpg"),
              ),
              Positioned(
                bottom: 3,
                right: 120,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF01ac66),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  padding: const EdgeInsets.all(5),
                  child: const Icon(Icons.camera_alt,
                      size: 15, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Jack William',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          const Text(
            'JackWilliam17014@gmail.com',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Personal Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 20),

          // Profile form fields instead of menu items
          Column(
            children: [
              BuildProfileFormField(
                prefixIcon: Icons.person,
                hintText: "Edit Profile",
                readOnly: false,
                onTap: () {},
              ),
              BuildProfileFormField(
                prefixIcon: Icons.payment,
                hintText: "Payment Method",
                readOnly: false,
                onTap: () {},
              ),
              BuildProfileFormField(
                prefixIcon: Icons.lock,
                hintText: "Old Passowrd",
                readOnly: true,
                onTap: () {},
              ),
              BuildProfileFormField(
                prefixIcon: Icons.lock,
                hintText: "New Passowrd",
                readOnly: true,
                onTap: () {},
              ),
              const SizedBox(height: 5),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Address',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 15),
              BuildProfileFormField(
                prefixIcon: Icons.location_pin,
                hintText: "Edit Address",
                readOnly: true,
                onTap: () {},
              ),
              const SizedBox(height: 15),
            ],
          ),
        ],
      ),
      // ✅ Bottom Update button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        color: Colors.white,
        child: ElevatedButton(
          onPressed: () {
            // Handle update action
            debugPrint("Update button pressed");
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: const Color(0xFF01ac66),
          ),
          child: const Text(
            "Update",
            style: TextStyle(
                fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
