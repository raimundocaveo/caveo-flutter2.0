class MonthlyService {
  final int month;
  final int year;
  final int totalServices;

  MonthlyService.fromMap(Map map)
      : month = map['month'],
        year = map['year'],
        totalServices = map['total'];
}
