import 'package:flutter/material.dart';

class BuildWidgetAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final bool centerTitle;

  const BuildWidgetAppbar({
    super.key,
    required this.title,
    this.onBack,
    this.centerTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: onBack ??
                () {
                  Navigator.pop(context); // default = pop
                },
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
      centerTitle: centerTitle,
    );
  }

  // required when using AppBar inside Scaffold
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
