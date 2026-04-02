import 'city.dart';

enum ListingCondition {
  newItem('جديد'),
  used('مستعمل');

  const ListingCondition(this.arabicName);
  final String arabicName;
}

enum SellerContactPreference {
  whatsappOnly('واتساب فقط'),
  inAppOnly('داخل التطبيق فقط'),
  both('واتساب + داخل التطبيق');

  const SellerContactPreference(this.arabicName);
  final String arabicName;
}

class Listing {
  Listing({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.subcategory,
    required this.price,
    required this.city,
    required this.sellerId,
    required this.createdAt,
    required this.condition,
    required this.contactPreference,
    this.area,
    this.negotiable = false,
    this.imagePlaceholders = const [],
    this.isFavorite = false,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final String subcategory;
  final double price;
  final City city;
  final String? area;
  final String sellerId;
  final DateTime createdAt;
  final bool negotiable;
  final ListingCondition condition;
  final SellerContactPreference contactPreference;
  final List<String> imagePlaceholders;
  bool isFavorite;
}
