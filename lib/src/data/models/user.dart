import 'city.dart';

class UserModel {
  UserModel({
    required this.id,
    required this.displayName,
    required this.phoneNumber,
    required this.city,
    this.isSeller = false,
    this.avatarUrl,
  });

  final String id;
  final String displayName;
  final String phoneNumber;
  final City city;
  final bool isSeller;
  final String? avatarUrl;
}
