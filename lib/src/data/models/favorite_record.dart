class FavoriteRecord {
  const FavoriteRecord({
    required this.id,
    required this.userId,
    required this.listingId,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String listingId;
  final DateTime createdAt;
}
