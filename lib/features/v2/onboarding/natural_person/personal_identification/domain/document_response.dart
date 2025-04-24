class DocumentResponse {
  final String frontImage;
  final String? backImage;

  DocumentResponse({
    required this.frontImage,
    this.backImage,
  });

  factory DocumentResponse.fromJson(Map<String, dynamic> json) {
    return DocumentResponse(
      frontImage: json['frontImage'] as String,
      backImage: json['backImage'] as String?,
    );
  }
}
