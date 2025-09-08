class PayerAPIModel {
  String documentNumber;
  String name;
  String email;
  int id;

  PayerAPIModel({
    required this.documentNumber,
    required this.name,
    required this.email,
    required this.id,
  });

  factory PayerAPIModel.fromJson(Map<String, dynamic> json) {
    return PayerAPIModel(
      documentNumber: json['cpf'] ?? json['cnpj'],
      name: json['name'],
      email: json['email'],
      id: json['id'],
    );
  }
}
