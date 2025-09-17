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
    final isNotEmptyCPF =
        (json['cpf'] != null && json['cpf'].toString().isNotEmpty);
    return PayerAPIModel(
      documentNumber: isNotEmptyCPF ? json['cpf'] : json['cnpj'],
      name: json['name'],
      email: json['email'],
      id: json['id'],
    );
  }
}
