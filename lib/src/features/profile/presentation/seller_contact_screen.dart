import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../services/whatsapp_service.dart';

class SellerContactScreen extends StatelessWidget {
  const SellerContactScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    final listingsRepo = GidashScope.of(context).listings;
    final listing = listingsRepo.byId(listingId);
    final seller = listingsRepo.sellerById(listing.sellerId);
    final whatsappAllowed =
        WhatsAppService.isWhatsAppAllowed(listing.contactPreference) && seller != null;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('التواصل مع البائع')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                seller?.displayName ?? 'بائع غير معروف',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('تفضيل التواصل: ${listing.contactPreference.arabicName}'),
              const SizedBox(height: 16),
              if (whatsappAllowed)
                FilledButton.icon(
                  onPressed: () async {
                    final ok = await WhatsAppService.openSellerWhatsApp(
                      phone: seller.phone,
                      listingTitle: listing.title,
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
                const Text('واتساب غير متاح لهذا الإعلان حسب تفضيل التواصل.'),
            ],
          ),
        ),
      ),
    );
  }
}
