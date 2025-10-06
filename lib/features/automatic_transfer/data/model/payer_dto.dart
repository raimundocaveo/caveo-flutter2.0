class PayerDTO {
  String name;

  PayerDTO({
    required this.name,
  });

  factory PayerDTO.fromJson(Map<String, dynamic> json) {
    return PayerDTO(
      name: json['name'],
    );
  }
}
