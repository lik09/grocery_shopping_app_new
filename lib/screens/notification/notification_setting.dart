import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_notification_setting.dart';

class NotificationSetting extends StatefulWidget {
  const NotificationSetting({super.key});

  @override
  State<NotificationSetting> createState() => _NotificationSettingState();
}

class _NotificationSettingState extends State<NotificationSetting> {
  bool _isNotificationOn = false; // track radio selection

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false, // we add our own back button

        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(width: 0), // optional spacing
            const Text(
              'Notification Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        centerTitle: false, // still recommended
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "General Notifications",
              initialValue: false,
              onChanged: (value) {
                print("Push Notifications: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "Payments",
              initialValue: false,
              onChanged: (value) {
                print("Push Payments: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "Sound",
              initialValue: false,
              onChanged: (value) {
                print("Push Sound: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "Vibrate",
              initialValue: false,
              onChanged: (value) {
                print("Push Vibrate: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "Special Offer",
              initialValue: false,
              onChanged: (value) {
                print("Push Special Offer: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "Cashback",
              initialValue: false,
              onChanged: (value) {
                print("Push Cashback: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
            BuildWidgetNotificationSetting(
              title: "Promo & Discount",
              initialValue: false,
              onChanged: (value) {
                print("Push Promo & Discount: $value");
              },
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      )),
    );
  }
}
