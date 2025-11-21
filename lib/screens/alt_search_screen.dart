import 'package:flutter/material.dart';

class AlertSearchScreen extends StatefulWidget {
  const AlertSearchScreen({super.key});

  @override
  State<AlertSearchScreen> createState() => _AlertSearchScreenState();
}

class _AlertSearchScreenState extends State<AlertSearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Example static list (like ListView data)
  final List<String> _items = [
    "John Doe",
    "Jane Smith",
    "Michael Johnson",
    "Alice Brown",
    "Robert White",
  ];

  List<String> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _filteredItems = List.from(_items);

    // Listen to text changes and print in console
    _searchController.addListener(() {
      final query = _searchController.text;
      print("Search Text: $query"); // 👈 prints to console
      _filterList(query);
    });
  }

  void _filterList(String query) {
    setState(() {
      _filteredItems = _items
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alert Search")),
      body: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          children: [
            // 🔍 Search Field
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search...",
                contentPadding: const EdgeInsets.all(10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // 🧭 List + Empty Text
            Expanded(
              child: _filteredItems.isNotEmpty
                  ? ListView.builder(
                itemCount: _filteredItems.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_filteredItems[index]),
                    onTap: () {
                      print("Tapped: ${_filteredItems[index]}");
                    },
                  );
                },
              )
                  : const Center(
                child: Text(
                  "No Results Found",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
