
import 'package:flutter/material.dart';

class BuildProfileFormField extends StatelessWidget {
  final IconData prefixIcon;
  final String hintText;
  final IconData suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;

  const BuildProfileFormField({
    super.key,
    required this.prefixIcon,
    required this.hintText,
    this.suffixIcon = Icons.edit,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextFormField(
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          prefixIcon: Icon(prefixIcon),
          hintText: hintText,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          suffixIcon: Icon(suffixIcon, size: 16),
        ),
      ),
    );
  }
}
