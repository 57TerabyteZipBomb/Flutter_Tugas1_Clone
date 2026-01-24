class FilmModel {
  String id;
  String name;
  String year;
  String length;
  String rating;
  String description;
  String imageUrl;
  int price;

  FilmModel({
    required this.id,
    required this.name,
    required this.year,
    required this.length,
    required this.rating,
    required this.description,
    required this.imageUrl,
    required this.price,
  });

  factory FilmModel.fromMap(String id, Map<String, dynamic> data) {
    return FilmModel(
      id: id,
      name: data['name'],
      year: data['year'],
      length: data['length'],
      rating: data['rating'],
      description: data['description'],
      imageUrl: data['imageUrl'],
      price: data['price'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "year": year,
      "length": length,
      "rating": rating,
      "description": description,
      "imageUrl": imageUrl,
      "price": price,
    };
  }
}
