class Business {
  final String id;
  final String name;
  final String category;
  final double rating;
  final int reviews;
  final bool isFavorite;
  final String imageUrl;
  final String description;

  Business({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.reviews,
    this.isFavorite = false,
    required this.imageUrl,
    required this.description,
  });

  Business copyWith({
    String? id,
    String? name,
    String? category,
    double? rating,
    int? reviews,
    bool? isFavorite,
    String? imageUrl,
    String? description,
  }) {
    return Business(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      isFavorite: isFavorite ?? this.isFavorite,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
    );
  }
}
