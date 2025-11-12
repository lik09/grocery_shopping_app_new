import 'package:flutter/material.dart';

// Drawer as a separate widget
class MenuEndDrawer extends StatelessWidget {
  const MenuEndDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 250, // customize width
      child: Column(
        children: [
          SizedBox(
            height: 100,
            child: DrawerHeader(
              padding: const EdgeInsets.fromLTRB(10.0, 16.0, 16.0, 8.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text("Menu",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.trending_up),
            title: const Text("Trending Offers"),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("Information Update"),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          ListTile(
            leading: const Icon(Icons.support),
            title: const Text("Support"),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Log Out"),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ],
      ),
    );
  }
}
