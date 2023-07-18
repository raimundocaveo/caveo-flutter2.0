import 'description_report.dart';

class Revenue {
  final double total;
  final List<DescriptionReport> clients;

  Revenue(this.total, this.clients);

  Revenue.fromMap(Map<String, dynamic> map)
      : total = map['total'].toDouble(),
        clients = List<DescriptionReport>.from(map['clients'].map((client) => DescriptionReport.fromMap(client)));
}
