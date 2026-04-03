import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../repositories/auth_repository.dart';
import '../repositories/listing_repository.dart';
import 'marketplace_backend.dart';
import 'mock_marketplace_backend.dart';
import 'supabase_marketplace_backend.dart';

class BackendClient {
  BackendClient({
    required AuthRepository authRepository,
    required ListingRepository listingRepository,
  }) : backend = _buildBackend(
          authRepository: authRepository,
          listingRepository: listingRepository,
        );

  final MarketplaceBackend backend;

  static MarketplaceBackend _buildBackend({
    required AuthRepository authRepository,
    required ListingRepository listingRepository,
  }) {
    if (AppConfig.canUseSupabase) {
      return SupabaseMarketplaceBackend(Supabase.instance.client);
    }

    return MockMarketplaceBackend(
      authRepository: authRepository,
      listingRepository: listingRepository,
    );
  }
}
