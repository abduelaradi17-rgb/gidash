import 'package:flutter/foundation.dart';

import '../backend/marketplace_backend.dart';
import '../models/city.dart';
import '../models/listing.dart';
import '../models/seller_contact.dart';

class ListingRepository extends ChangeNotifier {
  ListingRepository();

  int _idCounter = 100;
  MarketplaceBackend? _backend;
  String? Function()? _currentUserIdProvider;

  void attachBackend({
    required MarketplaceBackend backend,
    required String? Function() currentUserIdProvider,
  }) {
    _backend = backend;
    _currentUserIdProvider = currentUserIdProvider;
  }

  Map<String, SellerContact> _sellers = const {
    'u_1': SellerContact(
      id: 'u_1',
      displayName: 'أحمد سالم',
      phone: '218911111111',
      whatsAppNumber: '218911111111',
      city: City.tripoli,
      accountType: SellerAccountType.individual,
      profileImagePlaceholder: 'profile_u1',
    ),
    'u_2': SellerContact(
      id: 'u_2',
      displayName: 'معرض بنغازي',
      phone: '218922222222',
      whatsAppNumber: '218922222222',
      city: City.benghazi,
      accountType: SellerAccountType.business,
      profileImagePlaceholder: 'profile_u2',
      shopName: 'معرض بنغازي للأثاث',
      shopDescription: 'بيع أثاث منزلي ومكتبي بحالة ممتازة.',
      coverImagePlaceholder: 'cover_u2',
    ),
    'u_3': SellerContact(
      id: 'u_3',
      displayName: 'بائع مستقل',
      phone: '218933333333',
      whatsAppNumber: '218933333333',
      city: City.benghazi,
      accountType: SellerAccountType.individual,
      profileImagePlaceholder: 'profile_u3',
    ),
  };

  List<Listing> _listings = [
    Listing(
      id: 'l_1',
      title: 'هاتف مستعمل بحالة ممتازة',
      description: '64GB مع شاحن أصلي',
      category: 'إلكترونيات',
      subcategory: 'هواتف',
      price: 850,
      city: City.tripoli,
      sellerId: 'u_1',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      condition: ListingCondition.used,
      contactPreference: SellerContactPreference.whatsappOnly,
      negotiable: true,
      imagePlaceholders: ['img_1'],
    ),
    Listing(
      id: 'l_2',
      title: 'مكتب خشبي للمنزل',
      description: 'مناسب للدراسة والعمل',
      category: 'أثاث',
      subcategory: 'مكاتب',
      price: 420,
      city: City.benghazi,
      sellerId: 'u_2',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      condition: ListingCondition.used,
      contactPreference: SellerContactPreference.both,
      imagePlaceholders: ['img_2'],
    ),
    Listing(
      id: 'l_3',
      title: 'أريكة ثلاثية نظيفة',
      description: 'لون رمادي، استخدام خفيف',
      category: 'أثاث',
      subcategory: 'أرائك',
      price: 1200,
      city: City.tripoli,
      sellerId: 'u_1',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      condition: ListingCondition.used,
      contactPreference: SellerContactPreference.inAppOnly,
      imagePlaceholders: ['img_3', 'img_4'],
    ),
    Listing(
      id: 'l_4',
      title: 'دراجة هوائية للأطفال',
      description: 'مقاس صغير مع عجلات مساعدة',
      category: 'رياضة',
      subcategory: 'دراجات',
      price: 260,
      city: City.benghazi,
      sellerId: 'u_3',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      condition: ListingCondition.used,
      contactPreference: SellerContactPreference.whatsappOnly,
      imagePlaceholders: ['img_5'],
    ),
  ];

  void replaceFromBackend({
    required List<Listing> listings,
    required List<SellerContact> sellers,
  }) {
    _listings = listings;
    _sellers = {for (final seller in sellers) seller.id: seller};
    notifyListeners();
  }

  List<Listing> all() {
    final items = [..._listings];
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(items);
  }

  Listing byId(String id) => _listings.firstWhere((item) => item.id == id);

  SellerContact? sellerById(String sellerId) => _sellers[sellerId];

  List<SellerContact> allSellers() => _sellers.values.toList(growable: false);

  List<Listing> listingsBySeller(String sellerId) {
    final items = _listings.where((item) => item.sellerId == sellerId).toList();
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  List<Listing> favorites() =>
      _listings.where((item) => item.isFavorite).toList(growable: false);

  List<Listing> myListings(String sellerId) =>
      _listings.where((item) => item.sellerId == sellerId).toList(growable: false);

  void toggleFavorite(String listingId) {
    final listing = byId(listingId);
    listing.isFavorite = !listing.isFavorite;
    notifyListeners();

    final userId = _currentUserIdProvider?.call();
    if (userId != null) {
      _backend?.setFavorite(
        userId: userId,
        listingId: listing.id,
        isFavorite: listing.isFavorite,
      );
      _backend
          ?.setFavorite(
            userId: userId,
            listingId: listing.id,
            isFavorite: listing.isFavorite,
          )
          .catchError((error) => debugPrint('setFavorite sync failed: $error'));
    }
  }

  void createListing({
    required String title,
    required String description,
    required String category,
    required String subcategory,
    required City city,
    required String sellerId,
    required double price,
    required bool negotiable,
    required ListingCondition condition,
    required SellerContactPreference contactPreference,
    String? area,
    List<String> imagePlaceholders = const [],
  }) {
    final listing = Listing(
      id: 'l_${_idCounter++}',
      title: title,
      description: description,
      category: category,
      subcategory: subcategory,
      city: city,
      area: area,
      price: price,
      sellerId: sellerId,
      createdAt: DateTime.now(),
      negotiable: negotiable,
      condition: condition,
      contactPreference: contactPreference,
      imagePlaceholders: imagePlaceholders,
    );
    _listings.add(listing);
    notifyListeners();
    _backend?.createListing(listing);
    _backend
        ?.createListing(listing)
        .catchError((error) => debugPrint('createListing sync failed: $error'));
  }
}
