import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/data/product_data.dart';
import 'package:grocery_shopping_app_new/models/category.dart';
import 'package:grocery_shopping_app_new/screens/category/category_all_screen.dart';
import 'package:grocery_shopping_app_new/screens/notification/notifications.dart';
import 'package:grocery_shopping_app_new/screens/notification/notification_setting.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_menu_items.dart';
import 'package:grocery_shopping_app_new/widgets/build_widget_see_all.dart';
import 'package:grocery_shopping_app_new/widgets/card_widget.dart';
import 'package:grocery_shopping_app_new/widgets/category_widget_scroll_row.dart';
import 'package:grocery_shopping_app_new/widgets/filter_widget.dart';
import 'package:grocery_shopping_app_new/widgets/menu_end_drawer.dart';
import 'package:grocery_shopping_app_new/widgets/promo_side_carousel.dart';
import 'package:grocery_shopping_app_new/widgets/search_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

List<Category> _categories = [
  Category(title: "Meat", imageUrl: "images/category_images/meat.png"),
  Category(
      title: "Vegetable", imageUrl: "images/category_images/vegetable.png"),
  Category(title: "Fruit", imageUrl: "images/category_images/fruit.png"),
  Category(title: "Fish", imageUrl: "images/category_images/fish.png"),
  Category(title: "Milk Khmer", imageUrl: "images/category_images/milk_kh.jpg"),
];

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            SizedBox(width: 10),
            CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage('images/account/1.jpg')),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deliver to',
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
                Text(
                  'Jack William',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Notifications(),
                          ));
                    },
                    child: const Icon(Icons.message)),
                const SizedBox(width: 10),
                GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const NotificationSetting()));
                    },
                    child: const Icon(Icons.notifications)),
                const SizedBox(width: 5),
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.more_horiz, color: Colors.black),
                    onPressed: () {
                      Scaffold.of(context)
                          .openEndDrawer(); // open right side drawer
                    },
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        ],
      ),
      endDrawer: const MenuEndDrawer(), // use the drawer widget

      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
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
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: BuildWidgetSeeAll(
                title: "Category",
                actionText: "See All",
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryAllScreen(
                          categoryItem: _categories,
                        ),
                      ));
                },
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CategoryWidgetScrollRow(categories: _categories),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: BuildWidgetSeeAll(
                title: "Today's Offcer",
                actionText: "See All",
                onTap: () {
                  print("See All tapped!");
                },
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PromoSideCarousel(),
            ),
            const SizedBox(
              height: 20,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Recommended For You',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            //
            const BuildWidgetMenuItems(
              itemList: ["All", "Meat", "Vegetables", "Fruits", "Fish", "Milk"],
            ),
            const SizedBox(
              height: 20,
            ),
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
