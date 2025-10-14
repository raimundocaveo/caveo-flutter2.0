class PayerAPIModel {
  String documentNumber;
  String name;
  String email;
  int id;
  final String street;
  final String number;
  final String zipCode;
  final String neighborhood;
  final String acronym;

  PayerAPIModel({
    required this.documentNumber,
    required this.name,
    required this.email,
    required this.id,
    required this.street,
    required this.number,
    required this.zipCode,
    required this.neighborhood,
    required this.acronym,
  });

  String get fullAddress {
    final numberPart = number.isNotEmpty ? ', $number' : '';
    final neighborhoodPart = neighborhood.isNotEmpty ? ' - $neighborhood' : '';
    final cityPart = acronym.isNotEmpty ? ' - $acronym' : '';

    return '$street$numberPart$neighborhoodPart$cityPart, $zipCode';
  }

  factory PayerAPIModel.fromJson(Map<String, dynamic> json) {
    final isNotEmptyCPF =
        (json['cpf'] != null && json['cpf'].toString().isNotEmpty);
    return PayerAPIModel(
      documentNumber: isNotEmptyCPF ? json['cpf'] : json['cnpj'],
      name: json['name'],
      email: json['email'],
      id: json['id'],
      street: json['street'] ?? '',
      number: json['number'] ?? '',
      zipCode: json['cep'] ?? '',
      neighborhood: json['neighborhood'] ?? '',
      acronym: json['uf'] ?? '',
    );
  }
}
