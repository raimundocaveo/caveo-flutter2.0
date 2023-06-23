class MonthlyService {
  final int month;
  final int year;
  final int totalServices;

  MonthlyService.fromMap(Map<String, dynamic> map)
      : month = map['month'],
        year = map['year'],
        totalServices = map['total'];
}
