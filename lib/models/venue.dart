/// 🏛 Venue Model
/// Represents a wedding venue with details like name, location, price range, and capacity.
class Venue {
  /// Venue ka naam (e.g., "Royal Palace Banquet Hall")
  String name;

  /// Venue ki location (e.g., "Delhi, India")
  String location;

  /// Minimum price (e.g., ₹50,000)
  int minPrice;

  /// Maximum price (e.g., ₹2,00,000)
  int maxPrice;

  /// Kitne guests ki capacity hai (e.g., 500)
  int capacity;

  /// Constructor to initialize a Venue
  Venue({
    required this.name,
    required this.location,
    required this.minPrice,
    required this.maxPrice,
    required this.capacity,
  });

  /// JSON se Venue object banane ke liye factory constructor
  /// Example JSON:
  /// {
  ///   "name": "Royal Palace",
  ///   "location": "Delhi",
  ///   "minPrice": 50000,
  ///   "maxPrice": 200000,
  ///   "capacity": 500
  /// }
  factory Venue.fromJson(Map<String, dynamic> json) => Venue(
    name: json['name'],
    location: json['location'],
    minPrice: json['minPrice'],
    maxPrice: json['maxPrice'],
    capacity: json['capacity'],
  );
}
