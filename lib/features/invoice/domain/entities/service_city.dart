class InvoiceServiceCityEntity {
  String city;
  String uf;

  InvoiceServiceCityEntity({
    required this.city,
    required this.uf,
  });

  String get display => '$city - $uf';

  InvoiceServiceCityEntity copyWith({
    String? city,
    String? uf,
  }) {
    return InvoiceServiceCityEntity(
      city: city ?? this.city,
      uf: uf ?? this.uf,
    );
  }
}
