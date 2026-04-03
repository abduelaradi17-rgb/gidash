import '../models/admin/admin_summary.dart';
import '../models/category.dart';
import '../models/city_record.dart';
import '../models/featured_listing.dart';
import '../models/favorite_record.dart';
import '../models/listing.dart';
import '../models/report_record.dart';
import '../models/seller_contact.dart';
import '../models/user.dart';

abstract class MarketplaceBackend {
  Future<List<UserModel>> getUsers();
  Future<List<SellerContact>> getSellers();
  Future<List<Listing>> getListings();
  Future<List<FavoriteRecord>> getFavorites(String userId);
  Future<List<ReportRecord>> getReports();
  Future<List<CategoryModel>> getCategories();
  Future<List<CityRecord>> getCities();
  Future<List<FeaturedListing>> getFeaturedListings();

  Future<AdminSummary> getAdminSummary();
  Future<void> setListingFeatured(String listingId, {required bool featured});
  Future<void> moderateReport({
    required String reportId,
    required String status,
    String? note,
  });

  Future<void> upsertUser(UserModel user);
  Future<void> createListing(Listing listing);
  Future<void> setFavorite({
    required String userId,
    required String listingId,
    required bool isFavorite,
  });
}
