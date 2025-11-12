import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/models/category.dart';
import 'package:grocery_shopping_app_new/screens/category/each_category_screen.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_appbar.dart';

class CategoryAllScreen extends StatefulWidget {
  final List<Category> categoryItem;
  const CategoryAllScreen({super.key, required this.categoryItem});

  @override
  State<CategoryAllScreen> createState() => _CategoryAllScreenState();
}

class _CategoryAllScreenState extends State<CategoryAllScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BuildWidgetAppbar(title: 'Category'),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: SingleChildScrollView(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(), // parent scroll
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 1.3),
            itemCount: widget.categoryItem.length,
            itemBuilder: (context, index) {
              final item = widget.categoryItem[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EachCategoryScreen(),
                      ));
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F4F4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 5,
                        ),
                        SizedBox(
                            width: double.infinity,
                            height: 70,
                            // color: Colors.red,
                            child: Image.asset(
                              item.imageUrl,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.fitHeight,
                            )),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
