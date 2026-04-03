import 'city.dart';

enum SellerAccountType {
  individual('فردي'),
  business('متجر / نشاط تجاري');

  const SellerAccountType(this.arabicName);
  final String arabicName;
}

class SellerContact {
  const SellerContact({
    required this.id,
    required this.displayName,
    required this.phone,
    required this.whatsAppNumber,
    required this.city,
    required this.accountType,
    required this.profileImagePlaceholder,
    this.shopName,
    this.shopDescription,
    this.coverImagePlaceholder,
  });

  final String id;
  final String displayName;
  final String phone;
  final String whatsAppNumber;
  final City city;
  final SellerAccountType accountType;
  final String profileImagePlaceholder;
  final String? shopName;
  final String? shopDescription;
  final String? coverImagePlaceholder;

  bool get isBusiness => accountType == SellerAccountType.business;
}
