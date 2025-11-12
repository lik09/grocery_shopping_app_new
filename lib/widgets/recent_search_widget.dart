import 'package:flutter/material.dart';

class RecentSearchWidget extends StatefulWidget {
  const RecentSearchWidget({super.key});

  @override
  State<RecentSearchWidget> createState() => _RecentSearchWidgetState();
}

class _RecentSearchWidgetState extends State<RecentSearchWidget> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> recentSearches = [
    "Tomato Salad",
    "Chocolate Cake",
    "Fresh Onion",
  ];

  final List<String> similarMatches = [
    "Fish Sarsiado",
    "Tomato Soup",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Search",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          // Added scroll
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔎 Search Box
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color(0xFFF4F4F4),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 10),
                          const Icon(Icons.search, color: Color(0XFF01AC66)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              decoration: const InputDecoration(
                                hintText: "Tomato",
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.mic, color: Colors.black54),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Image.asset(
                    'images/icons/filter.png',
                    width: 28,
                    height: 28,
                    color: const Color(0XFF01AC66),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 🕘 Recent Searches
              const Text(
                "Recent Searches",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              ...recentSearches.map((item) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.history, color: Colors.grey),
                    title: Text(item),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, color: Colors.black54),
                      onPressed: () {
                        setState(() {
                          recentSearches.remove(item);
                        });
                      },
                    ),
                  )),

              const SizedBox(height: 20),

              const Text(
                "Similar Matches",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              ...similarMatches.map((item) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.history, color: Colors.grey),
                    title: Text(item),
                    trailing:
                        const Icon(Icons.open_in_new, color: Colors.black54),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
