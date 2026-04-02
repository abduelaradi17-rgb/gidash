abstract final class WhatsAppService {
  static Uri buildSellerContactUri(String phone, {String? message}) {
    final text = message ?? 'السلام عليكم، مهتم بالإعلان.';
    return Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(text)}');
  }
}
