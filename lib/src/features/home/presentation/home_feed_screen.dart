import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../features/common/widgets/listing_card.dart';
import '../../../features/listing/presentation/listing_detail_screen.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final listingsRepo = GidashScope.of(context).listings;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AnimatedBuilder(
        animation: listingsRepo,
        builder: (context, _) {
          final listings = listingsRepo.all();
          return ListView.builder(
            itemCount: listings.length,
            itemBuilder: (context, index) {
              final listing = listings[index];
              return ListingCard(
                listing: listing,
                onToggleFavorite: () => listingsRepo.toggleFavorite(listing.id),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ListingDetailScreen(listingId: listing.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
