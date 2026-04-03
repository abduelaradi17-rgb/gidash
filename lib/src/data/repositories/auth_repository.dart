import 'package:flutter/foundation.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../backend/backend_exception.dart';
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
    try {
      if (AppConfig.canUseSupabase) {
        final auth = Supabase.instance.client.auth;
        final sessionUser = auth.currentUser ?? (await auth.signInAnonymously()).user;
        if (sessionUser == null) {
          throw const BackendUnauthorizedException('تعذر إنشاء جلسة Supabase');
        }

        _currentUser = UserModel(
          id: sessionUser.id,
          displayName: 'مستخدم جديد',
          phoneNumber: phone,
          city: City.tripoli,
          role: UserRole.buyer,
          isSeller: false,
        );
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 500));
        _currentUser = UserModel(
          id: 'u_1',
          displayName: 'مستخدم جديد',
          phoneNumber: phone,
          city: City.tripoli,
          role: UserRole.buyer,
          isSeller: false,
        );
      }

      notifyListeners();
      final user = _currentUser;
      if (user != null) {
        await _backend?.upsertUser(user);
      }
    } catch (e) {
      debugPrint('loginWithPhone failed: $e');
      rethrow;
    }
  }

  Future<void> logout() async {
    if (AppConfig.canUseSupabase) {
      await Supabase.instance.client.auth.signOut();
    }
    _currentUser = null;
    notifyListeners();
  }
}
