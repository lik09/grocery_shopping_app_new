import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_appbar.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_see_all.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({super.key});

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

final List<Map<String, dynamic>> itemList = [
  {"id": 1, "title": "Meat"},
  {"id": 2, "title": "Vegetable"},
  {"id": 3, "title": "Fruit"},
  {"id": 4, "title": "Dairy"},
];

class _FilterWidgetState extends State<FilterWidget> {
  int? selectedCategoryIndex; // for categories
  int? selectedGridIndex; // for grid buttons

  @override
  Widget build(BuildContext context) {
    final List<String> items = [
      "Most Sold",
      "Discount",
      "New Items",
      "Voucher"
    ];

    return Scaffold(
      appBar: const BuildWidgetAppbar(title: 'Filters'),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              BuildWidgetSeeAll(
                title: 'Categories',
                actionText: 'See All',
                onTap: () {},
              ),
              const SizedBox(
                height: 20,
              ),
              ...List.generate(
                itemList.length,
                (index) {
                  final item = itemList[index];
                  final isSelected = selectedCategoryIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = index;
                      });
                      debugPrint('Category ${item['title']} tapped');
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF01ac66)
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        title: Text(
                          item['title'],
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Text(
                          '${item['id'] + 47} Items',
                          style: TextStyle(
                            fontSize: 14,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(
                height: 20,
              ),
              BuildWidgetSeeAll(
                title: 'Others',
                actionText: 'See All',
                onTap: () {},
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                shrinkWrap: true, // important inside scroll view
                physics:
                    const NeverScrollableScrollPhysics(), // disable inner scroll
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 columns
                  mainAxisSpacing: 15, // vertical spacing
                  crossAxisSpacing: 15, // horizontal spacing
                  childAspectRatio: 3, // square cells
                ),
                itemBuilder: (context, index) {
                  final isSelected = selectedGridIndex == index;

                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected
                          ? const Color(0xFF01ac66) // selected color
                          : const Color(0xFFF4F4F4), // default color
                      foregroundColor: isSelected
                          ? const Color(0xFFF4F4F4)
                          : const Color(0xFF111111),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        selectedGridIndex = index; // update selected button
                      });
                      debugPrint('${items[index]} pressed');
                    },
                    child: Text(items[index]),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        color: Colors.white,
        child: ElevatedButton(
          onPressed: () {
            // Handle update action
            debugPrint("Apply Filter pressed");
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: const Color(0xFF01ac66),
          ),
          child: const Text(
            "Apply Filter",
            style: TextStyle(
                fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
