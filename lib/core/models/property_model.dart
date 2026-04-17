/// Property listing model for مستأجر app.
class PropertyModel {
  const PropertyModel({
    required this.id,
    required this.title,
    required this.city,
    required this.neighborhood,
    required this.price,
    required this.priceUnit,
    required this.listingType,
    required this.propertyType,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.imagePath,
    required this.agentId,
    this.description = '',
    this.amenities = const [],
    this.isFeatured = false,
    this.isPremium = false,
    this.isNearby = false,
  });

  final String id;
  final String title;
  final String city;
  final String neighborhood;
  final double price;
  final String priceUnit;    // "سنوياً" | "شهرياً"
  final String listingType;  // "إيجار" | "بيع"
  final String propertyType; // "شقة" | "فيلا" | "استوديو" | "دور"
  final int bedrooms;
  final int bathrooms;
  final double area;
  final String imagePath;
  final String agentId;
  final String description;
  final List<String> amenities;
  final bool isFeatured;
  final bool isPremium;
  final bool isNearby;

  String get fullAddress => '$city، حي $neighborhood';

  String get formattedPrice {
    if (price >= 1000) {
      return '${(price / 1000).toStringAsFixed(price % 1000 == 0 ? 0 : 1)}k';
    }
    return price.toStringAsFixed(0);
  }
}
