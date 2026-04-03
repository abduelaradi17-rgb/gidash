import 'package:flutter/foundation.dart';

import '../models/city.dart';
import '../models/user.dart';

class AuthRepository extends ChangeNotifier {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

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
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
