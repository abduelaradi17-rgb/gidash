import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../features/common/widgets/listing_card.dart';
import '../../../features/listing/presentation/listing_detail_screen.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = GidashScope.of(context);
    final listingsRepo = scope.listings;
    final userId = scope.auth.currentUser?.id;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AnimatedBuilder(
        animation: listingsRepo,
        builder: (context, _) {
          if (userId == null) {
            return const Center(child: Text('سجل الدخول أولاً'));
          }

          final mine = listingsRepo.myListings(userId);
          if (mine.isEmpty) {
            return const Center(child: Text('ليس لديك إعلانات بعد'));
            return const Center(
              child: Text('ليس لديك إعلانات بعد\nاضغط + لإضافة أول إعلان', textAlign: TextAlign.center),
            );
          }

          return ListView.builder(
            itemCount: mine.length,
            itemBuilder: (context, index) {
              final listing = mine[index];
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
