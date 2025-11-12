import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/models/category.dart';

class CategoryWidgetScrollRow extends StatefulWidget {
  final List<Category> categories;
  const CategoryWidgetScrollRow({super.key, required this.categories});

  @override
  State<CategoryWidgetScrollRow> createState() =>
      _CategoryWidgetScrollRowState();
}



class _CategoryWidgetScrollRowState extends State<CategoryWidgetScrollRow> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120, // height of each item + spacing
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: widget.categories.length,
        itemBuilder: (context, index) {
          final category = widget.categories[index];
          return Container(
            width: 100,
            margin: EdgeInsets.only(right: 20, left: index == 0 ? 20 : 0),
            decoration: BoxDecoration(
              // color: Colors.red.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: GestureDetector(
              onTap: () {
                print('Name: ${widget.categories[index].title}');
              },
              child: Column(
                children: [
                  Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage(category.imageUrl),
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    category.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
