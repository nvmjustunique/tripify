enum StayCategory { hotel, guesthouse, resort, apartment }

class Stay {
  final String id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final double pricePerNight;
  final double rating;
  final int reviews;
  final StayCategory category;
  final bool isWishlisted;

  Stay({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.pricePerNight,
    required this.rating,
    required this.reviews,
    required this.category,
    this.isWishlisted = false,
  });

  Stay copyWith({bool? isWishlisted, String? description}) {
    return Stay(
      id: id,
      name: name,
      location: location,
      description: description ?? this.description,
      imageUrl: imageUrl,
      pricePerNight: pricePerNight,
      rating: rating,
      reviews: reviews,
      category: category,
      isWishlisted: isWishlisted ?? this.isWishlisted,
    );
  }
}
