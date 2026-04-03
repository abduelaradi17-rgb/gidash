import 'package:flutter/material.dart';

import '../../../core/theme/gidash_brand.dart';
import '../../../data/models/listing.dart';

class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Listing listing;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  color: GidashBrand.primaryPurple.withOpacity(0.12),
                  alignment: Alignment.center,
                  child: Text(
                    listing.imagePlaceholders.isNotEmpty
                        ? listing.imagePlaceholders.first
                        : 'صورة الإعلان',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: InkWell(
                    onTap: onToggleFavorite,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(
                        listing.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: listing.isFavorite ? GidashBrand.accentPink : GidashBrand.darkNeutral,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Chip(label: Text(listing.city.arabicName)),
                      const SizedBox(width: 6),
                      if (listing.negotiable)
                        const Chip(
                          label: Text('قابل للتفاوض'),
                          backgroundColor: Color(0xFFFCE9F4),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${listing.price.toStringAsFixed(0)} د.ل',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: GidashBrand.primaryPurple,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${listing.category} • ${listing.subcategory}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
