import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/venue.dart';

/// VenueScreen: Shows list of wedding venues with filters
class VenueScreen extends StatefulWidget {
  const VenueScreen({super.key});
  @override
  State<VenueScreen> createState() => _VenueScreenState();
}

class _VenueScreenState extends State<VenueScreen> {
  // All venues loaded from JSON
  List<Venue> venues = [];

  // Filtered venues after applying capacity/budget
  List<Venue> filtered = [];

  // Controllers for input fields
  final capacityController = TextEditingController();
  final budgetController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadVenues(); // Load venue data at startup
  }

  /// Load venue data from JSON file in assets
  Future<void> _loadVenues() async {
    final jsonStr = await rootBundle.loadString('assets/data/venues.json');
    final data = (json.decode(jsonStr) as List)
        .map((e) => Venue.fromJson(e))
        .toList();

    setState(() {
      venues = data;   // Store all venues
      filtered = data; // Initially show all venues
    });
  }

  /// Apply filter based on min capacity & max budget
  void _filterVenues() {
    final minCap = int.tryParse(capacityController.text);
    final maxBudget = int.tryParse(budgetController.text);

    setState(() {
      filtered = venues.where((v) {
        final capOk = minCap == null || v.capacity >= minCap;
        final budgetOk = maxBudget == null || v.minPrice <= maxBudget;
        return capOk && budgetOk;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        // SliverAppBar: Scrollable header with image & filter fields
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            floating: true,
            snap: true,
            pinned: false,
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(height: 8),

                  // Wedding image in header
                  Image.asset("assets/images/wedding.png", height: 100),

                  // Filter row: capacity, budget, filter button
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Min Capacity Input
                        Expanded(
                          child: TextField(
                            controller: capacityController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: "Min Capacity",
                              prefixIcon: Icon(Icons.people_alt_outlined),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Max Budget Input
                        Expanded(
                          child: TextField(
                            controller: budgetController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: "Max Budget (₹)",
                              prefixIcon: Icon(Icons.currency_rupee),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Filter Button
                        ElevatedButton(
                          onPressed: _filterVenues,
                          child: const Text("Filter"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],

        // Venue List
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: filtered.length,
          itemBuilder: (context, i) {
            final v = filtered[i];
            return Card(
              child: ListTile(
                leading: const Icon(
                  Icons.location_city,
                  size: 32,
                  color: Colors.pink,
                ),
                title: Text(
                  v.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  // Show location + price range in K
                  "${v.location} • ₹${v.minPrice ~/ 1000}K - ₹${v.maxPrice ~/ 1000}K",
                ),
                trailing: Chip(
                  label: Text("${v.capacity} guests",style: TextStyle(fontWeight: FontWeight.w700,color: Colors.black87),),
                  backgroundColor: Colors.pink.shade50,
                  side: BorderSide.none,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
