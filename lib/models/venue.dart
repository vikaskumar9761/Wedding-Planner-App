// class Venue {
//   String name;
//   String location;
//   int minPrice;
//   int maxPrice;
//   int capacity;
//
//   Venue({
//     required this.name,
//     required this.location,
//     required this.minPrice,
//     required this.maxPrice,
//     required this.capacity,
//   });
//
//   factory Venue.fromJson(Map<String, dynamic> json) {
//     return Venue(
//       name: json['name'],
//       location: json['location'],
//       minPrice: json['minPrice'],
//       maxPrice: json['maxPrice'],
//       capacity: json['capacity'],
//     );
//   }
// }

class Venue {
  String name;
  String location;
  int minPrice;
  int maxPrice;
  int capacity;

  Venue({
    required this.name,
    required this.location,
    required this.minPrice,
    required this.maxPrice,
    required this.capacity,
  });

  factory Venue.fromJson(Map<String, dynamic> json) => Venue(
    name: json['name'],
    location: json['location'],
    minPrice: json['minPrice'],
    maxPrice: json['maxPrice'],
    capacity: json['capacity'],
  );
}

