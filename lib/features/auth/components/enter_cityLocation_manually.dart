import 'package:dharmayana/core/const/lists.dart';
import 'package:flutter/material.dart';

class ManualCityEntryScreen extends StatefulWidget {
  const ManualCityEntryScreen({super.key});

  @override
  State<ManualCityEntryScreen> createState() => _ManualCityEntryScreenState();
}

class _ManualCityEntryScreenState extends State<ManualCityEntryScreen> {
  final TextEditingController _controller = TextEditingController();

  late final List<Map<String, String>> _searchIndex;
  List<Map<String, String>> _filteredResults = [];

  @override
  void initState() {
    super.initState();

    _searchIndex = [];

    indiaStatesAndCities.forEach((state, cities) {
      _searchIndex.add({"state": state, "city": state, "type": "state"});

      for (final city in cities) {
        _searchIndex.add({"state": state, "city": city, "type": "city"});
      }
    });
  }

  void _onSearch(String query) {
    if (query.trim().isEmpty) {
      setState(() => _filteredResults = []);
      return;
    }

    final q = query.toLowerCase();

    setState(() {
      _filteredResults = _searchIndex.where((item) {
        return item["city"]!.toLowerCase().contains(q) ||
            item["state"]!.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enter City")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: "Search your city or state",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_controller.text.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            "Start typing your city or town name to search.\n\n"
            "We’ll show the correct Panchang and timings for your place.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
        ),
      );
    }

    if (_filteredResults.isEmpty) {
      return const Center(
        child: Text(
          "No matching city found",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: _filteredResults.length,
      itemBuilder: (context, index) {
        final item = _filteredResults[index];

        return ListTile(
          title: Text(item["city"]!),
          subtitle: item["type"] == "city"
              ? Text(item["state"]!)
              : const Text("State"),
          leading: Icon(
            item["type"] == "city" ? Icons.location_city : Icons.map,
          ),
          onTap: () {
            Navigator.pop(context, "${item["city"]}, ${item["state"]}");
          },
        );
      },
    );
  }
}
