class Graphic {
  double amount;
  int status;

  Graphic.fromMap(Map<String, dynamic> map)
      : amount = map['amount'].toDouble(),
        status = map['status'];
}
