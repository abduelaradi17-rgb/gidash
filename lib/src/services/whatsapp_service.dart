import 'package:url_launcher/url_launcher.dart';

import '../data/models/listing.dart';

abstract final class WhatsAppService {
  static bool isWhatsAppAllowed(SellerContactPreference preference) {
    return preference == SellerContactPreference.whatsappOnly ||
        preference == SellerContactPreference.both;
  }

  static Uri buildSellerContactUri(
    String phone, {
    required String listingTitle,
    String? message,
  }) {
    final text = message ?? 'السلام عليكم، مهتم بالإعلان: $listingTitle';
    return Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(text)}');
  }

  static Future<bool> openSellerWhatsApp({
    required String phone,
    required String listingTitle,
  }) async {
    final uri = buildSellerContactUri(phone, listingTitle: listingTitle);
    if (!await canLaunchUrl(uri)) {
      return false;
    }
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
