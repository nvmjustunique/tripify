class Trip {
  final String id;
  final String title;
  final String location;
  final String imageUrl;
  final double price;
  final int durationDays;
  final String description;
  final List<String> highlights;
  final Map<int, ItineraryDay> itinerary;
  final bool isWishlisted;

  Trip({
    required this.id,
    required this.title,
    required this.location,
    required this.imageUrl,
    required this.price,
    required this.durationDays,
    required this.description,
    required this.highlights,
    required this.itinerary,
    this.isWishlisted = false,
  });

  Trip copyWith({bool? isWishlisted}) {
    return Trip(
      id: id,
      title: title,
      location: location,
      imageUrl: imageUrl,
      price: price,
      durationDays: durationDays,
      description: description,
      highlights: highlights,
      itinerary: itinerary,
      isWishlisted: isWishlisted ?? this.isWishlisted,
    );
  }
}

class ItineraryDay {
  final String title;
  final String activities;
  final String stay;
  final String travelInfo;

  ItineraryDay({
    required this.title,
    required this.activities,
    required this.stay,
    required this.travelInfo,
  });
}
