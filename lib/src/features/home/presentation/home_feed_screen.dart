import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../core/theme/gidash_brand.dart';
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
          final featured = listings.take(2).toList();

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'ابحث عن منتجات، متاجر، أو فئات...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: Container(
                      margin: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: GidashBrand.primaryPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const _SectionTitle(title: 'الفئات السريعة'),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: const [
                    _CategoryChip(label: 'إلكترونيات'),
                    _CategoryChip(label: 'أثاث'),
                    _CategoryChip(label: 'سيارات'),
                    _CategoryChip(label: 'رياضة'),
                    _CategoryChip(label: 'عقارات'),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const _SectionTitle(title: 'إعلانات مميزة'),
              ...featured.map(
                (listing) => ListingCard(
                  listing: listing,
                  onToggleFavorite: () => listingsRepo.toggleFavorite(listing.id),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ListingDetailScreen(listingId: listing.id),
                      ),
                    );
                  },
                ),
              ),
              const _SectionTitle(title: 'الأحدث في السوق'),
              ...listings.map(
                (listing) => ListingCard(
                  listing: listing,
                  onToggleFavorite: () => listingsRepo.toggleFavorite(listing.id),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ListingDetailScreen(listingId: listing.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: GidashBrand.darkNeutral,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Chip(
        label: Text(label),
      ),
    );
  }
}
