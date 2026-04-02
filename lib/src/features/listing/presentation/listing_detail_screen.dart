import 'package:flutter/material.dart';

import '../../../app.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    final listings = GidashScope.of(context).listings;
    final listing = listings.byId(listingId);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تفاصيل الإعلان')),
        body: AnimatedBuilder(
          animation: listings,
          builder: (context, _) {
            final current = listings.byId(listing.id);
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  current.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text('${current.category} • ${current.subcategory}'),
                const SizedBox(height: 12),
                Text(current.description),
                const SizedBox(height: 12),
                if (current.area != null) Text('المنطقة: ${current.area}'),
                const SizedBox(height: 8),
                Text('الحالة: ${current.condition.arabicName}'),
                const SizedBox(height: 8),
                Text('التواصل: ${current.contactPreference.arabicName}'),
                const SizedBox(height: 8),
                if (current.negotiable)
                  const Text('السعر قابل للتفاوض', style: TextStyle(color: Colors.teal)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: current.imagePlaceholders
                      .map(
                        (image) => Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey.shade300,
                          alignment: Alignment.center,
                          child: Text(image, textAlign: TextAlign.center),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Chip(label: Text(current.city.arabicName)),
                    const Spacer(),
                    Text(
                      '${current.price.toStringAsFixed(0)} د.ل',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => listings.toggleFavorite(current.id),
                  icon: Icon(
                    current.isFavorite ? Icons.favorite : Icons.favorite_border,
                  ),
                  label: Text(
                    current.isFavorite ? 'إزالة من المفضلة' : 'إضافة إلى المفضلة',
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
