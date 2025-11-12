import 'package:flutter/material.dart';

class BuildWidgetSeeAll extends StatelessWidget {
  final String title;       // left text
  final String actionText;  // right text (like "See All")
  final VoidCallback onTap; // tap action

  const BuildWidgetSeeAll({
    super.key,
    required this.title,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            height: 1.3,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: const TextStyle(
              color: Color(0XFF01AC66),
            ),
          ),
        ),
      ],
    );
  }
}
