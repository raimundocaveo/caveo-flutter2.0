class Metadata {
  final int totalData;
  final int totalPages;
  final int currentPage;

  Metadata({
    required this.totalData,
    required this.totalPages,
    required this.currentPage,
  });

  factory Metadata.fromJson(Map<String, dynamic>? json) {
    return Metadata(
      totalData: json?['total'] ?? 0,
      totalPages: json?['last_page'] ?? 1,
      currentPage: json?['current_page'] ?? 1,
    );
  }
}
