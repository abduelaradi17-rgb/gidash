import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../services/whatsapp_service.dart';

class ProfilePlaceholderScreen extends StatelessWidget {
  const ProfilePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = GidashScope.of(context);
    final user = scope.auth.currentUser;
    final seller = user == null ? null : scope.listings.sellerById(user.id);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('الملف الشخصي (MVP)'),
            const SizedBox(height: 12),
            if (seller == null)
              const Text('لا يوجد ملف بائع مرتبط حالياً.')
            else ...[
              Text('اسم البائع: ${seller.displayName}'),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: () async {
                  final ok = await WhatsAppService.openSellerWhatsApp(
                    phone: seller.phone,
                    listingTitle: 'استفسار من صفحة الملف الشخصي',
                  );
                  if (!context.mounted || ok) {
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تعذر فتح واتساب على هذا الجهاز')),
                  );
                },
                icon: const Icon(Icons.chat),
                label: const Text('تواصل واتساب'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
