import 'package:flutter/material.dart';

import '../../../app.dart';
import 'seller_profile_screen.dart';

class ProfilePlaceholderScreen extends StatelessWidget {
  const ProfilePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = GidashScope.of(context);
    final user = scope.auth.currentUser;

    if (user == null) {
      return const Directionality(
        textDirection: TextDirection.rtl,
        child: Center(child: Text('يرجى تسجيل الدخول')),
      );
    }

    return SellerProfileScreen(sellerId: user.id);
  }
}
