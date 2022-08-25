class Total {
  double value;
  String currency;

  Total.fromMap(Map<String, dynamic> map)
      : value = map['value'],
        currency = map['currency'];
}
