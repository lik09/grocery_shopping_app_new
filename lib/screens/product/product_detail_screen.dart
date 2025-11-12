import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/models/cart.dart';
import 'package:grocery_shopping_app_new/models/product.dart';
import 'package:grocery_shopping_app_new/widgets/expandable_text_widget.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Product Image

              Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.all(16),
                    height: 240,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: AssetImage(widget.product.image),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Positioned(
                      left: 20,
                      top: 20,
                      child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios)))
                ],
              ),

              // Product Info
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.product.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              widget.product.category,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(widget.product.rating.toString()),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Icons Row
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Color(0xFFF4F4F4),
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                const Icon(Icons.local_shipping,
                                    color: Colors.orange),
                                const SizedBox(height: 4),
                                Text("\$${widget.product.deliveryFee}"),
                              ],
                            ),
                            Column(
                              children: [
                                const Icon(Icons.location_on,
                                    color: Colors.green),
                                const SizedBox(height: 4),
                                Text("${widget.product.distance} km"),
                              ],
                            ),
                            Column(
                              children: [
                                const Icon(Icons.local_offer,
                                    color: Colors.teal),
                                const SizedBox(height: 4),
                                Text(widget.product.offer),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Product Features
                    const Text(
                      "Product Features",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),

                    ExpandableTextWidget(
                        text: widget.product.description, trimLines: 3),
                    const SizedBox(height: 16),

                    // Price
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Price',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            )),
                        Row(
                          children: [
                            Text(
                              "\$${widget.product.price}",
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "\$${widget.product.oldPrice}",
                              style: const TextStyle(
                                decoration: TextDecoration.lineThrough,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Add to Cart Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Cart.add(widget.product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Color(0xFF01AC66),
                  content: Text("${widget.product.name} added to cart"),
                  duration: Duration(seconds: 1),
                ),
              );
              setState(() {});
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Add To Cart",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
