import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../core/theme/gidash_brand.dart';
import '../../../features/common/widgets/listing_card.dart';
import '../../../features/listing/presentation/listing_detail_screen.dart';
import '../../../services/whatsapp_service.dart';

class SellerProfileScreen extends StatelessWidget {
  const SellerProfileScreen({
    super.key,
    required this.sellerId,
    this.referenceListingId,
  });

  final String sellerId;
  final String? referenceListingId;

  @override
  Widget build(BuildContext context) {
    final repo = GidashScope.of(context).listings;
    final seller = repo.sellerById(sellerId);
    final listings = repo.listingsBySeller(sellerId);

    if (seller == null) {
      return const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(body: Center(child: Text('لم يتم العثور على البائع'))),
      );
    }

    final referenceListing =
        referenceListingId == null ? null : repo.byId(referenceListingId!);
    final whatsappAllowed = referenceListing != null
        ? WhatsAppService.isWhatsAppAllowed(referenceListing.contactPreference)
        : listings.any(
            (item) => WhatsAppService.isWhatsAppAllowed(item.contactPreference),
          );

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(seller.isBusiness ? (seller.shopName ?? seller.displayName) : seller.displayName),
        ),
        body: AnimatedBuilder(
          animation: repo,
          builder: (context, _) {
            final sellerListings = repo.listingsBySeller(sellerId);
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  height: seller.isBusiness ? 140 : 90,
                  color: Colors.grey.shade300,
                  color: GidashBrand.primaryPurple.withOpacity(0.14),
                  alignment: Alignment.center,
                  child: Text(seller.isBusiness
                      ? (seller.coverImagePlaceholder ?? 'cover_placeholder')
                      : seller.profileImagePlaceholder),
                ),
                const SizedBox(height: 12),
                Text(
                  seller.displayName,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                Text('نوع الحساب: ${seller.accountType.arabicName}'),
                Text('المدينة: ${seller.city.arabicName}'),
                Text('الهاتف: ${seller.phone}'),
                Text('نوع الحساب: ${seller.accountType.arabicName}', style: Theme.of(context).textTheme.bodyMedium),
                Text('المدينة: ${seller.city.arabicName}'),
                Text('الهاتف: ${seller.phone}'),
                const SizedBox(height: 2),
                Text('واتساب: ${seller.whatsAppNumber}'),
                if (seller.isBusiness) ...[
                  const SizedBox(height: 8),
                  Text('اسم المتجر: ${seller.shopName ?? '-'}'),
                  const SizedBox(height: 4),
                  Text('نبذة: ${seller.shopDescription ?? '-'}'),
                ],
                const SizedBox(height: 12),
                if (whatsappAllowed)
                  FilledButton.icon(
                    onPressed: () async {
                      final ok = await WhatsAppService.openSellerWhatsApp(
                        phone: seller.whatsAppNumber,
                        listingTitle: referenceListing?.title ?? 'استفسار عام عن الإعلانات',
                      );
                      if (!context.mounted || ok) {
                        return;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تعذر فتح واتساب على هذا الجهاز')),
                      );
                    },
                    icon: const Icon(Icons.chat),
                    label: const Text('تواصل عبر واتساب'),
                  )
                else
                  const ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('واتساب غير متاح حسب تفضيل الإعلان'),
                  ),
                const SizedBox(height: 12),
                Text(
                  'إعلانات البائع',
                  seller.isBusiness ? 'إعلانات المتجر' : 'إعلانات البائع',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (sellerListings.isEmpty)
                  const Text('لا توجد إعلانات حالياً')
                else
                  ...sellerListings.map(
                    (listing) => ListingCard(
                      listing: listing,
                      onToggleFavorite: () => repo.toggleFavorite(listing.id),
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
      ),
    );
  }
}
