import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/data/product_data.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_appbar.dart';
import 'package:grocery_shopping_app_new/widgets/card_widget.dart';
import 'package:grocery_shopping_app_new/widgets/filter_widget.dart';
import 'package:grocery_shopping_app_new/widgets/search_widget.dart';

class EachCategoryScreen extends StatefulWidget {
  const EachCategoryScreen({super.key});

  @override
  State<EachCategoryScreen> createState() => _EachCategoryScreenState();
}

class _EachCategoryScreenState extends State<EachCategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BuildWidgetAppbar(title: 'Vegetable'),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SearchWidget(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FilterWidget(),
                    ));
              },
            ),
            // const SizedBox(height: 10),
            // Grid of items

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CardWidget(products: products), // ✅ use product data
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
