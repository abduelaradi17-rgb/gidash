class FeaturedListing {
  const FeaturedListing({
    required this.listingId,
    required this.rank,
    required this.startsAt,
    required this.endsAt,
  });

  final String listingId;
  final int rank;
  final DateTime startsAt;
  final DateTime endsAt;
}
