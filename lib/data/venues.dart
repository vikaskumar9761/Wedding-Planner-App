class Venue {
  String name;
  String location;
  String priceRange;
  int capacity;

  Venue({
    required this.name,
    required this.location,
    required this.priceRange,
    required this.capacity,
  });

  factory Venue.fromJson(Map<String, dynamic> json) {
    return Venue(
      name: json['name'],
      location: json['location'],
      priceRange: json['priceRange'],
      capacity: json['capacity'],
    );
  }
}
