import 'city.dart';

enum UserRole {
  buyer('مشتري'),
  seller('بائع'),
  admin('مدير');

  const UserRole(this.arabicName);
  final String arabicName;
}

class UserModel {
  UserModel({
    required this.id,
    required this.displayName,
    required this.phoneNumber,
    required this.city,
    this.role = UserRole.seller,
    this.isSeller = false,
    this.avatarUrl,
  });

  final String id;
  final String displayName;
  final String phoneNumber;
  final City city;
  final UserRole role;
  final bool isSeller;
  final String? avatarUrl;
}
