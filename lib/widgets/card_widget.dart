import 'package:flutter/material.dart';

import 'package:grocery_shopping_app_new/models/cart.dart';
import 'package:grocery_shopping_app_new/models/favorite.dart';
import 'package:grocery_shopping_app_new/screens/product/product_detail_screen.dart';
import '../models/product.dart';

class CardWidget extends StatefulWidget {
  final List<Product> products; // use Product instead of String

  const CardWidget({super.key, required this.products});

  @override
  State<CardWidget> createState() => _CardWidgetState();
}

class _CardWidgetState extends State<CardWidget> {
  List<bool> isSelectFavList = [];
  List<Product> cart = []; // <-- store cart items

  @override
  void initState() {
    super.initState();
    // Initialize favorite list
    isSelectFavList = List.generate(widget.products.length, (_) => false);
  }

  @override
  void didUpdateWidget(covariant CardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update favorite list if the number of products changes
    if (oldWidget.products.length != widget.products.length) {
      isSelectFavList = List.generate(widget.products.length, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    int crossAxisCount = 2;
    double spacing = 20;
    double cardHeight = 260;

    int rows = (widget.products.length / crossAxisCount).ceil();
    double gridHeight = rows * cardHeight + (rows - 1) * spacing;

    return SizedBox(
      height: gridHeight,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          childAspectRatio: 1 /
              (cardHeight /
                  ((MediaQuery.of(context).size.width -
                          40 - // padding
                          (crossAxisCount - 1) * spacing) /
                      crossAxisCount)),
        ),
        itemCount: widget.products.length,
        itemBuilder: (context, index) {
          final product = widget.products[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product),
                  ));
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Favorite icon
                    InkWell(
                      onTap: () {
                        setState(() {
                          if (Favorite.isFavorite(product)) {
                            Favorite.remove(product);
                          } else {
                            Favorite.add(product);
                          }
                        });
                      },
                      child: Icon(
                        Favorite.isFavorite(product)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Favorite.isFavorite(product)
                            ? Colors.red
                            : Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // Product image
                    Container(
                      width: double.infinity,
                      height: 120,
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.fitHeight,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // Product name
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        height: 1.3,
                      ),
                    ),

                    // Product category
                    Text(
                      product.category,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF9D9D9D),
                        height: 1.3,
                      ),
                    ),

                    // Price and add icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${product.price}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Cart.add(product); // <-- MUST use this
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Color(0xFF01AC66),
                                content: Text("${product.name} added to cart"),
                                duration: Duration(seconds: 1),
                              ),
                            );
                            setState(() {}); // optional: refresh if needed

                            print(
                                "Cart items: ${cart.map((e) => e.name).toList()}"); // debug
                          },
                          child: const Icon(
                            Icons.add_circle_outline_outlined,
                            size: 29,
                            color: Color(0xFF01AC66),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
