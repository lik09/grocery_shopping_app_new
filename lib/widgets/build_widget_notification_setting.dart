import 'package:flutter/material.dart';

class BuildWidgetNotificationSetting extends StatefulWidget {
  final String title;
  final bool initialValue; // parameter for default state
  final ValueChanged<bool>? onChanged; // callback when toggled

  const BuildWidgetNotificationSetting({
    super.key,
   required this.title,   
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<BuildWidgetNotificationSetting> createState() =>
      _BuildWidgetNotificationSettingState();
}

class _BuildWidgetNotificationSettingState
    extends State<BuildWidgetNotificationSetting> {
  late bool _isNotificationOn;

  @override
  void initState() {
    super.initState();
    _isNotificationOn = widget.initialValue; // use parameter
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              
              widget.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Transform.scale(
              scale: 0.9,
              child: Switch(
                value: _isNotificationOn,
                onChanged: (bool value) {
                  setState(() {
                    _isNotificationOn = value;
                  });
                  widget.onChanged?.call(value); // notify parent
                },
                activeColor: Colors.white,
                activeTrackColor: Colors.green,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
