class InvoiceToReceiveDTO {
  int id;
  num total;
  String expectedDate;
  PayerDTO payer;

  InvoiceToReceiveDTO({
    required this.id,
    required this.total,
    required this.expectedDate,
    required this.payer,
  });

  factory InvoiceToReceiveDTO.fromJson(Map<String, dynamic> json) {
    return InvoiceToReceiveDTO(
      id: json['id'],
      total: json['total'],
      expectedDate: json['expectedDate'],
      payer: PayerDTO.fromJson(json['payer'] as Map<String, dynamic>),
    );
  }

  static List<InvoiceToReceiveDTO> listFromJson(List<dynamic> jsonList) {
    return jsonList
        .map(
          (json) => InvoiceToReceiveDTO.fromJson(
            json as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}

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
