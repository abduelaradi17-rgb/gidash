import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../features/common/widgets/listing_card.dart';
import '../../../features/listing/presentation/listing_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final listingsRepo = GidashScope.of(context).listings;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AnimatedBuilder(
        animation: listingsRepo,
        builder: (context, _) {
          final favorites = listingsRepo.favorites();
          if (favorites.isEmpty) {
            return const Center(child: Text('لا توجد عناصر في المفضلة بعد'));
            return const Center(
              child: Text('لا توجد عناصر في المفضلة بعد\nابدأ بحفظ الإعلانات التي تعجبك', textAlign: TextAlign.center),
            );
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final listing = favorites[index];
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
