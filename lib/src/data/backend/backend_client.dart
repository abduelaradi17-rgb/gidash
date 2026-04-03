import '../repositories/auth_repository.dart';
import '../repositories/listing_repository.dart';
import 'marketplace_backend.dart';
import 'mock_marketplace_backend.dart';

class BackendClient {
  BackendClient({
    required AuthRepository authRepository,
    required ListingRepository listingRepository,
  }) : backend = MockMarketplaceBackend(
          authRepository: authRepository,
          listingRepository: listingRepository,
        );

  final MarketplaceBackend backend;
}
