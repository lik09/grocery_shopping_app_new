import 'package:flutter/material.dart';

class BuildWidgetMenuItems extends StatefulWidget {
  final List<String> itemList; // ✅ parameter

  const BuildWidgetMenuItems({
    super.key,
    required this.itemList,
  });

  @override
  State<BuildWidgetMenuItems> createState() => _BuildWidgetMenuItemsState();
}

class _BuildWidgetMenuItemsState extends State<BuildWidgetMenuItems> {
  int _selectedIndex = 0; // ✅ default selected index = 0

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.itemList.length,
        itemBuilder: (context, index) {
          final bool isSelected = _selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index; // ✅ update selected index
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 18, left: index == 0 ? 20 : 0),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF01AC66)
                    : const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 1,
                    spreadRadius: 0,
                    offset: const Offset(0, 0), // shadow direction
                  ),
                ],
              ),
              child: Center(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                  child: Text(
                    widget.itemList[index], // ✅ dynamic text from parameter
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      // color: Color(0xFFF4F4F4),
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
