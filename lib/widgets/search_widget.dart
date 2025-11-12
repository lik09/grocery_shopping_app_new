import 'package:flutter/material.dart';
import 'package:grocery_shopping_app_new/widgets/recent_search_widget.dart';

class SearchWidget extends StatefulWidget {
  final VoidCallback onTap; // tap action
  const SearchWidget({
    super.key,
    required this.onTap,
  });

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Search input takes all available width
            GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => RecentSearchWidget()));
              },
              child: Container(
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFF4F4F4),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search,
                              color: Color(0xFF01Ac66),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              'Search',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(Icons.mic),
                    ),
                  ],
                ),
              ),
            ),

            GestureDetector(
              onTap: widget.onTap,
              child: Image.asset(
                'images/icons/filter.png',
                width: 25,
                height: 25,
                color: const Color(0XFF01AC66),
              ),
            )
          ],
        ),
      ),
    );
  }
}
