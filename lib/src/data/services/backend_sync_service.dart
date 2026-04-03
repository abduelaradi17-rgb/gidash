import '../backend/marketplace_backend.dart';
import '../repositories/listing_repository.dart';

class BackendSyncService {
  BackendSyncService({
    required this.backend,
    required this.listingRepository,
  });

  final MarketplaceBackend backend;
  final ListingRepository listingRepository;

  Future<void> hydrateInitialData() async {
    final listings = await backend.getListings();
    final sellers = await backend.getSellers();
    if (listings.isEmpty || sellers.isEmpty) {
      return;
    }
    listingRepository.replaceFromBackend(listings: listings, sellers: sellers);
  }
}
