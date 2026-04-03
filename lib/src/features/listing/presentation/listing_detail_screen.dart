import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../core/theme/gidash_brand.dart';
import '../../../features/profile/presentation/seller_profile_screen.dart';
import '../../../services/whatsapp_service.dart';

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
            final seller = listings.sellerById(current.sellerId);
            final whatsappAllowed =
                WhatsAppService.isWhatsAppAllowed(current.contactPreference) &&
                    seller != null;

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
                const SizedBox(height: 10),
                if (whatsappAllowed)
                  FilledButton.icon(
                    onPressed: () async {
                      final ok = await WhatsAppService.openSellerWhatsApp(
                        phone: seller.phone,
                        listingTitle: current.title,
                      );
                      if (!context.mounted || ok) {
                        return;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تعذر فتح واتساب على هذا الجهاز')),
                      );
                    },
                    icon: const Icon(Icons.chat),
                    label: const Text('راسل عبر واتساب'),
                  )
                else
                  const ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('واتساب غير متاح لهذا الإعلان'),
                    subtitle: Text('تفضيل التواصل الحالي لا يسمح بواتساب.'),
                  ),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => SellerProfileScreen(sellerId: current.sellerId, referenceListingId: current.id),
                      ),
                    );
                  },
                  child: const Text('عرض ملف البائع/المتجر'),
              children: [
                Container(
                  height: 220,
                  color: GidashBrand.primaryPurple.withOpacity(0.12),
                  alignment: Alignment.center,
                  child: Text(
                    current.imagePlaceholders.isNotEmpty
                        ? current.imagePlaceholders.first
                        : 'صورة الإعلان',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current.title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${current.price.toStringAsFixed(0)} د.ل',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: GidashBrand.primaryPurple,
                              fontSize: 26,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(label: Text(current.city.arabicName)),
                          Chip(label: Text(current.category)),
                          Chip(label: Text(current.subcategory)),
                          if (current.negotiable) const Chip(label: Text('قابل للتفاوض')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(current.description),
                      const SizedBox(height: 10),
                      if (current.area != null) Text('المنطقة: ${current.area}'),
                      const SizedBox(height: 6),
                      Text('الحالة: ${current.condition.arabicName}'),
                      Text('التواصل: ${current.contactPreference.arabicName}'),
                      const SizedBox(height: 14),
                      FilledButton.icon(
                        onPressed: () => listings.toggleFavorite(current.id),
                        icon: Icon(
                          current.isFavorite ? Icons.favorite : Icons.favorite_border,
                        ),
                        label: Text(
                          current.isFavorite ? 'إزالة من المفضلة' : 'إضافة إلى المفضلة',
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (whatsappAllowed)
                        FilledButton.icon(
                          onPressed: () async {
                            final ok = await WhatsAppService.openSellerWhatsApp(
                              phone: seller.phone,
                              listingTitle: current.title,
                            );
                            if (!context.mounted || ok) {
                              return;
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('تعذر فتح واتساب على هذا الجهاز')),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: GidashBrand.accentPink,
                          ),
                          icon: const Icon(Icons.chat),
                          label: const Text('راسل عبر واتساب'),
                        )
                      else
                        const ListTile(
                          leading: Icon(Icons.info_outline),
                          title: Text('واتساب غير متاح لهذا الإعلان'),
                          subtitle: Text('تفضيل التواصل الحالي لا يسمح بواتساب.'),
                        ),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => SellerProfileScreen(
                                sellerId: current.sellerId,
                                referenceListingId: current.id,
                              ),
                            ),
                          );
                        },
                        child: const Text('عرض ملف البائع/المتجر'),
                      ),
                    ],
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
