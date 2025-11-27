class RestoModel {
  final String id;
  final String name;
  final String description;
  final String pictureId;
  final String city;
  final double rating;
  
  // Field Detail (Nullable)
  final String? address;
  final List<String> categories;
  final List<String> menus; // Gabungan food & drink biar simpel

  RestoModel({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.rating,
    this.address,
    this.categories = const [],
    this.menus = const [],
  });

  String get imageUrl => "https://restaurant-api.dicoding.dev/images/medium/$pictureId";

  factory RestoModel.fromJson(Map<String, dynamic> json) {
    return RestoModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      pictureId: json['pictureId'],
      city: json['city'],
      rating: (json['rating'] as num).toDouble(),
      address: json['address'],
      categories: json['categories'] != null 
          ? (json['categories'] as List).map((e) => e['name'].toString()).toList() 
          : [],
      menus: json['menus'] != null 
          ? [
              ...(json['menus']['foods'] as List).map((e) => e['name'].toString()),
              ...(json['menus']['drinks'] as List).map((e) => e['name'].toString())
            ] 
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'pictureId': pictureId,
      'city': city,
      'rating': rating,
    };
  }
}