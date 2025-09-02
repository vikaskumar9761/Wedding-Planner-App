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

  Future<void> _loadVenues() async {
    final jsonStr = await rootBundle.loadString('assets/data/venues.json');
    final data = (json.decode(jsonStr) as List)
        .map((e) => Venue.fromJson(e))
        .toList();
    setState(() {
      venues = data;
      filtered = data;
    });
  }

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
                  Image.asset("assets/images/wedding.png", height: 100),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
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
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: filtered.length,
          itemBuilder: (context, i) {
            final v = filtered[i];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.location_city,
                    size: 32, color: Colors.pink),
                title: Text(v.name,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(
                  "${v.location} • ₹${v.minPrice ~/ 1000}K - ₹${v.maxPrice ~/ 1000}K",
                ),
                trailing: Chip(
                  label: Text("${v.capacity} guests"),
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
