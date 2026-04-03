import '../models/admin/admin_summary.dart';
import '../models/category.dart';
import '../models/city_record.dart';
import '../models/featured_listing.dart';
import '../models/favorite_record.dart';
import '../models/listing.dart';
import '../models/report_record.dart';
import '../models/seller_contact.dart';
import '../models/user.dart';
import '../repositories/auth_repository.dart';
import '../repositories/listing_repository.dart';
import 'marketplace_backend.dart';

class MockMarketplaceBackend implements MarketplaceBackend {
  MockMarketplaceBackend({
    required this.authRepository,
    required this.listingRepository,
  });

  final AuthRepository authRepository;
  final ListingRepository listingRepository;

  final List<ReportRecord> _reports = [
    ReportRecord(
      id: 'r_1',
      listingId: 'l_2',
      reporterUserId: 'u_1',
      reason: 'محتوى غير واضح',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  final List<FeaturedListing> _featured = [];

  @override
  Future<List<UserModel>> getUsers() async {
    final user = authRepository.currentUser;
    if (user == null) {
      return [];
    }
    return [user];
  }

  @override
  Future<List<SellerContact>> getSellers() async => listingRepository.allSellers();

  @override
  Future<List<Listing>> getListings() async => listingRepository.all();

  @override
  Future<List<FavoriteRecord>> getFavorites(String userId) async {
    final favorites = listingRepository.favorites();
    return favorites
        .asMap()
        .entries
        .map(
          (entry) => FavoriteRecord(
            id: 'fav_${entry.key + 1}',
            userId: userId,
            listingId: entry.value.id,
            createdAt: DateTime.now(),
          ),
        )
        .toList();
  }

  @override
  Future<List<ReportRecord>> getReports() async => List.unmodifiable(_reports);

  @override
  Future<List<CategoryModel>> getCategories() async => const [
        CategoryModel(id: 'cat_elec', nameAr: 'إلكترونيات', subcategories: ['هواتف', 'حاسوب', 'ملحقات']),
        CategoryModel(id: 'cat_furn', nameAr: 'أثاث', subcategories: ['مكاتب', 'أرائك', 'غرف نوم']),
        CategoryModel(id: 'cat_sport', nameAr: 'رياضة', subcategories: ['دراجات', 'أجهزة رياضية']),
      ];

  @override
  Future<List<CityRecord>> getCities() async => const [
        CityRecord(id: 'tripoli', nameAr: 'طرابلس'),
        CityRecord(id: 'benghazi', nameAr: 'بنغازي'),
      ];

  @override
  Future<List<FeaturedListing>> getFeaturedListings() async => List.unmodifiable(_featured);

  @override
  Future<AdminSummary> getAdminSummary() async {
    return AdminSummary(
      totalUsers: (await getUsers()).length,
      totalListings: (await getListings()).length,
      totalReportsOpen: _reports.where((r) => r.status == ReportStatus.open).length,
      totalFeatured: _featured.length,
    );
  }

  @override
  Future<void> setListingFeatured(String listingId, {required bool featured}) async {
    _featured.removeWhere((item) => item.listingId == listingId);
    if (featured) {
      _featured.add(
        FeaturedListing(
          listingId: listingId,
          rank: _featured.length + 1,
          startsAt: DateTime.now(),
          endsAt: DateTime.now().add(const Duration(days: 7)),
        ),
      );
    }
  }

  @override
  Future<void> moderateReport({
    required String reportId,
    required String status,
    String? note,
  }) async {
    // Scaffold in mock mode only.
  }

  @override
  Future<void> upsertUser(UserModel user) async {
    // Mock mode: auth repository remains source of truth.
  }

  @override
  Future<void> createListing(Listing listing) async {
    // ListingRepository already updates local state in mock mode.
  }

  @override
  Future<void> setFavorite({
    required String userId,
    required String listingId,
    required bool isFavorite,
  }) async {
    // ListingRepository already updates local state in mock mode.
  }
}
