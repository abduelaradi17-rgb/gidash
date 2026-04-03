enum ReportStatus { open, reviewed, closed }

class ReportRecord {
  const ReportRecord({
    required this.id,
    required this.listingId,
    required this.reporterUserId,
    required this.reason,
    required this.createdAt,
    this.status = ReportStatus.open,
  });

  final String id;
  final String listingId;
  final String reporterUserId;
  final String reason;
  final DateTime createdAt;
  final ReportStatus status;
}
