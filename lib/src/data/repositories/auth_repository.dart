import 'package:flutter/foundation.dart';

import '../backend/marketplace_backend.dart';
import '../models/city.dart';
import '../models/user.dart';

class AuthRepository extends ChangeNotifier {
  UserModel? _currentUser;
  MarketplaceBackend? _backend;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  void attachBackend(MarketplaceBackend backend) {
    _backend = backend;
  }

  Future<void> loginWithPhone({
    required String phone,
    required String otp,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _currentUser = UserModel(
      id: 'u_1',
      displayName: 'مستخدم جديد',
      phoneNumber: phone,
      city: City.tripoli,
      role: UserRole.admin,
      isSeller: true,
    );
    notifyListeners();
    final user = _currentUser;
    if (user != null) {
      await _backend?.upsertUser(user);
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
