// ignore_for_file: public_member_api_docs, sort_constructors_first
class BillingDetails {
  double amount;
  int month;
  int year;
  bool isDuty;

  BillingDetails({
    required this.amount,
    required this.month,
    required this.year,
    required this.isDuty,
  });

  BillingDetails.fromMap(Map<String, dynamic> map)
      : amount = map['amount'].toDouble(),
        month = map['month'],
        year = map['year'],
        isDuty = map['isDuty'] == 0 ? false : true;
}
