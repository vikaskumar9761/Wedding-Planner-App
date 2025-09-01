import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/venue.dart';

class VenueScreen extends StatefulWidget {
  const VenueScreen({super.key});

  @override
  State<VenueScreen> createState() => _VenueScreenState();
}

class _VenueScreenState extends State<VenueScreen> {
  List<Venue> venues = [];
  List<Venue> filtered = [];

  final capacityController = TextEditingController();
  final budgetController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadVenues();
  }

  void _loadVenues() async {
    final String response = await rootBundle.loadString('assets/data/venues.json');
    final data = json.decode(response) as List;
    venues = data.map((v) => Venue.fromJson(v)).toList();
    setState(() {
      filtered = venues;
    });
  }

  void _filterVenues() {
    int? minCapacity = int.tryParse(capacityController.text);
    int? maxBudget = int.tryParse(budgetController.text);

    setState(() {
      filtered = venues.where((v) {
        bool capacityMatch = minCapacity == null || v.capacity >= minCapacity;
        bool budgetMatch = maxBudget == null || v.minPrice <= maxBudget;
        return capacityMatch && budgetMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: capacityController,
                    decoration: const InputDecoration(
                      labelText: "Min Capacity",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: budgetController,
                    decoration: const InputDecoration(
                      labelText: "Max Budget (₹)",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _filterVenues, child: const Text("Filter")),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final v = filtered[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(v.name),
                    subtitle: Text("${v.location} | ₹${v.minPrice ~/ 1000}K - ₹${v.maxPrice ~/ 1000}K"),
                    trailing: Text("${v.capacity} guests"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
