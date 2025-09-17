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
      totalData: json?['totalData'] ?? 0,
      totalPages: json?['totalPages'] ?? 1,
      currentPage: json?['currentPage'] ?? 1,
    );
  }
}
