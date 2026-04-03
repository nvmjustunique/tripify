enum ShopCategory { food, shopping, antiques, market }

class Shop {
  final String id;
  final String name;
  final String description;
  final String location;
  final String imageUrl;
  final ShopCategory category;

  Shop({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.imageUrl,
    required this.category,
  });
}
