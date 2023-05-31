class CompanyData {
  final String? name;
  final String? situation;
  final String? neighbourhood;
  final String? street;
  final String? number;
  final String? zipCode;
  final String? city;
  final String? fantasyName;
  final String? openning;
  final String? uf;
  final String? cnpj;

  CompanyData.fromMap(Map<String, dynamic> map)
      : name = map['name'],
        situation = map['situation'],
        neighbourhood = map['neighbourhood'],
        street = map['street'],
        number = map['number'],
        zipCode = map['zipCode'],
        city = map['city'],
        fantasyName = map['fantasyName'],
        openning = map['openning'],
        uf = map['uf'],
        cnpj = map['cnpj'];
}
