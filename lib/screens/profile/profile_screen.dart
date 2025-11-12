import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/screens/home/main_home_screen.dart';
import 'package:grocery_shopping_app_new/screens/profile/edit_profile_screen.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_appbar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Example menu items for profile
  final List<Map<String, dynamic>> menuItems = [
    {"icon": Icons.person, "title": "Edit Profile"},
    {"icon": Icons.payment, "title": "Payment Method"},
    {"icon": Icons.language, "title": "Langauge"},
    {"icon": Icons.help_outline, "title": "Order History"},
    {"icon": Icons.person_add, "title": "Invite Friends"},
    {"icon": Icons.help_center, "title": "Help Center"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BuildWidgetAppbar(
        title: "Profile",
        onBack: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainHomeScreen()),
          );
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

          const SizedBox(height: 30),

          // Profile menu items
          ...menuItems.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: Icon(item["icon"], color: Colors.black87),
                title: Text(item["title"]),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // Handle menu actions
                  // Action for the whole tile
                  if (item["title"] == "Edit Profile") {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EditProfileScreen()));
                  } else {
                    debugPrint("${item["title"]} tapped");
                  }
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
