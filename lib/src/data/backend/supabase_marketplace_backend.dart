import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/admin/admin_summary.dart';
import '../models/category.dart';
import '../models/city.dart';
import '../models/city_record.dart';
import '../models/featured_listing.dart';
import '../models/favorite_record.dart';
import '../models/listing.dart';
import '../models/report_record.dart';
import '../models/seller_contact.dart';
import '../models/user.dart';
import 'marketplace_backend.dart';

class SupabaseMarketplaceBackend implements MarketplaceBackend {
  SupabaseMarketplaceBackend(this._client);

  final SupabaseClient _client;

  @override
  Future<List<UserModel>> getUsers() async {
    final rows = await _client.from('users').select();
    return rows
        .map(
          (row) => UserModel(
            id: row['id'] as String,
            displayName: row['display_name'] as String? ?? 'مستخدم',
            phoneNumber: row['phone_number'] as String? ?? '',
            city: _mapCity(row['city_id'] as String? ?? 'tripoli'),
            role: _mapRole(row['role'] as String? ?? 'buyer'),
            isSeller: (row['role'] as String? ?? 'buyer') != 'buyer',
          ),
        )
        .toList();
  }

  @override
  Future<List<SellerContact>> getSellers() async {
    final rows = await _client.from('seller_profiles').select('''
      user_id,account_type,whatsapp_number,profile_image_placeholder,
      shop_name,shop_description,cover_image_placeholder,
      users!inner(id,display_name,phone_number,city_id)
    ''');

    return rows.map((row) {
      final user = row['users'] as Map<String, dynamic>;
      return SellerContact(
        id: row['user_id'] as String,
        displayName: user['display_name'] as String? ?? 'بائع',
        phone: user['phone_number'] as String? ?? '',
        whatsAppNumber: row['whatsapp_number'] as String? ?? user['phone_number'] as String? ?? '',
        city: _mapCity(user['city_id'] as String? ?? 'tripoli'),
        accountType: (row['account_type'] as String? ?? 'individual') == 'business'
            ? SellerAccountType.business
            : SellerAccountType.individual,
        profileImagePlaceholder: row['profile_image_placeholder'] as String? ?? 'profile_placeholder',
        shopName: row['shop_name'] as String?,
        shopDescription: row['shop_description'] as String?,
        coverImagePlaceholder: row['cover_image_placeholder'] as String?,
      );
    }).toList();
  }

  @override
  Future<List<Listing>> getListings() async {
    final rows = await _client.from('listings').select();

    return rows
        .map(
          (row) => Listing(
            id: row['id'] as String,
            title: row['title'] as String? ?? '',
            description: row['description'] as String? ?? '',
            category: row['category_id'] as String? ?? '',
            subcategory: row['subcategory'] as String? ?? '',
            price: ((row['price'] as num?) ?? 0).toDouble(),
            city: _mapCity(row['city_id'] as String? ?? 'tripoli'),
            area: row['area'] as String?,
            sellerId: row['seller_id'] as String? ?? '',
            createdAt: DateTime.tryParse(row['created_at'] as String? ?? '') ?? DateTime.now(),
            negotiable: row['negotiable'] as bool? ?? false,
            condition: _mapCondition(row['condition'] as String? ?? 'used'),
            contactPreference: _mapPreference(row['contact_preference'] as String? ?? 'both'),
            imagePlaceholders: const [],
          ),
        )
        .toList();
  }

  @override
  Future<List<FavoriteRecord>> getFavorites(String userId) async {
    final rows = await _client.from('favorites').select().eq('user_id', userId);
    return rows
        .map(
          (row) => FavoriteRecord(
            id: (row['id']).toString(),
            userId: row['user_id'] as String,
            listingId: row['listing_id'] as String,
            createdAt: DateTime.tryParse(row['created_at'] as String? ?? '') ?? DateTime.now(),
          ),
        )
        .toList();
  }

  @override
  Future<List<ReportRecord>> getReports() async {
    final rows = await _client.from('reports').select();
    return rows
        .map(
          (row) => ReportRecord(
            id: row['id'] as String,
            listingId: row['listing_id'] as String,
            reporterUserId: row['reporter_user_id'] as String,
            reason: row['reason'] as String? ?? '',
            createdAt: DateTime.tryParse(row['created_at'] as String? ?? '') ?? DateTime.now(),
            status: _mapReportStatus(row['status'] as String? ?? 'open'),
          ),
        )
        .toList();
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final categoryRows = await _client.from('categories').select();
    final subRows = await _client.from('category_subcategories').select();

    return categoryRows.map((category) {
      final categoryId = category['id'] as String;
      final subs = subRows
          .where((row) => row['category_id'] == categoryId)
          .map((row) => row['name_ar'] as String)
          .toList();
      return CategoryModel(
        id: categoryId,
        nameAr: category['name_ar'] as String,
        subcategories: subs,
        isActive: category['is_active'] as bool? ?? true,
      );
    }).toList();
  }

  @override
  Future<List<CityRecord>> getCities() async {
    final rows = await _client.from('cities').select();
    return rows
        .map(
          (row) => CityRecord(
            id: row['id'] as String,
            nameAr: row['name_ar'] as String,
            isActive: row['is_active'] as bool? ?? true,
          ),
        )
        .toList();
  }

  @override
  Future<List<FeaturedListing>> getFeaturedListings() async {
    final rows = await _client.from('featured_listings').select();
    return rows
        .map(
          (row) => FeaturedListing(
            listingId: row['listing_id'] as String,
            rank: row['rank'] as int? ?? 0,
            startsAt: DateTime.tryParse(row['starts_at'] as String? ?? '') ?? DateTime.now(),
            endsAt: DateTime.tryParse(row['ends_at'] as String? ?? '') ?? DateTime.now(),
          ),
        )
        .toList();
  }

  @override
  Future<AdminSummary> getAdminSummary() async {
    final users = await getUsers();
    final listings = await getListings();
    final reports = await getReports();
    final featured = await getFeaturedListings();

    return AdminSummary(
      totalUsers: users.length,
      totalListings: listings.length,
      totalReportsOpen: reports.where((item) => item.status == ReportStatus.open).length,
      totalFeatured: featured.length,
    );
  }

  @override
  Future<void> setListingFeatured(String listingId, {required bool featured}) async {
    if (featured) {
      await _client.from('featured_listings').upsert({
        'listing_id': listingId,
        'rank': 1,
        'starts_at': DateTime.now().toIso8601String(),
        'ends_at': DateTime.now().add(const Duration(days: 7)).toIso8601String(),
      });
    } else {
      await _client.from('featured_listings').delete().eq('listing_id', listingId);
    }
  }

  @override
  Future<void> upsertUser(UserModel user) async {
    await _client.from('users').upsert({
      'id': user.id,
      'display_name': user.displayName,
      'phone_number': user.phoneNumber,
      'city_id': user.city.name,
      'role': user.role.name,
    });
  }

  @override
  Future<void> createListing(Listing listing) async {
    await _client.from('listings').insert({
      'id': listing.id,
      'seller_id': listing.sellerId,
      'title': listing.title,
      'description': listing.description,
      'category_id': listing.category,
      'subcategory': listing.subcategory,
      'city_id': listing.city.name,
      'area': listing.area,
      'price': listing.price,
      'negotiable': listing.negotiable,
      'condition': listing.condition.name,
      'contact_preference': listing.contactPreference.name,
    });
  }

  @override
  Future<void> setFavorite({
    required String userId,
    required String listingId,
    required bool isFavorite,
  }) async {
    if (isFavorite) {
      await _client.from('favorites').upsert({
        'user_id': userId,
        'listing_id': listingId,
      });
    } else {
      await _client
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('listing_id', listingId);
    }
  }

  UserRole _mapRole(String value) {
    switch (value) {
      case 'admin':
        return UserRole.admin;
      case 'seller':
        return UserRole.seller;
      default:
        return UserRole.buyer;
    }
  }

  City _mapCity(String value) {
    return value == 'benghazi' ? City.benghazi : City.tripoli;
  }

  ListingCondition _mapCondition(String value) {
    return value == 'newItem' ? ListingCondition.newItem : ListingCondition.used;
  }

  SellerContactPreference _mapPreference(String value) {
    switch (value) {
      case 'whatsappOnly':
        return SellerContactPreference.whatsappOnly;
      case 'inAppOnly':
        return SellerContactPreference.inAppOnly;
      default:
        return SellerContactPreference.both;
    }
  }

  ReportStatus _mapReportStatus(String value) {
    switch (value) {
      case 'closed':
        return ReportStatus.closed;
      case 'reviewed':
        return ReportStatus.reviewed;
      default:
        return ReportStatus.open;
    }
  }
}
