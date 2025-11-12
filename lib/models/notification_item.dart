import 'package:flutter/material.dart';

class NotificationItem {
  final IconData icon;
  final String title;
  final String date;
  final String description;
  final bool iconCheck;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.date,
    required this.description,
    this.iconCheck = false,
  });
}
