import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:grocery_shopping_app_new/models/notification_item.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  final List<NotificationItem> notifications = [
    NotificationItem(
      icon: Icons.card_giftcard,
      title: "Credit Card Connected",
      date: "01 Jan, 2025",
      description:
          "Your credit card has been successfully linked to your account.",
      iconCheck: true,
    ),
    NotificationItem(
      icon: Icons.card_travel,
      title: "Orders cancelled",
      date: "02 Jan, 2025",
      description: "You successfully updated your profile picture.",
      iconCheck: false,
    ),
    NotificationItem(
      icon: Icons.account_circle,
      title: "Profile Updated",
      date: "02 Jan, 2025",
      description: "You successfully updated your profile picture.",
      iconCheck: false,
    ),
    NotificationItem(
      icon: Icons.lock,
      title: "Password Changed",
      date: "03 Jan, 2025",
      description: "Your account password was changed successfully.",
      iconCheck: true,
    ),
  ];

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
                'Notification',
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return Card(
                  color: const Color(0xFFF4F4F4),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color.fromARGB(197, 173, 223, 201),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Icon(
                                  notification.icon,
                                  color: const Color(0xFF01AC66),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    notification.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification.date,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          notification.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        if (notification.iconCheck)
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.done_all, color: Colors.green)
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ));
  }
}
