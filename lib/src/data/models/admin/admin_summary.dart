class AdminSummary {
  const AdminSummary({
    required this.totalUsers,
    required this.totalListings,
    required this.totalReportsOpen,
    required this.totalFeatured,
  });

  final int totalUsers;
  final int totalListings;
  final int totalReportsOpen;
  final int totalFeatured;
}
