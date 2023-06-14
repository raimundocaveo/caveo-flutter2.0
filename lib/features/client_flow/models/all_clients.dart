import '../../../models/client.dart';

class AllClients {
  List<Client> naturalPerson;
  List<Client> legalPerson;

  AllClients.fromMap(Map<String, dynamic> map)
      : naturalPerson = List<Client>.from(map['naturalPerson']?.map((e) => Client.fromMap(e))),
        legalPerson = List<Client>.from(map['legalPerson']?.map((e) => Client.fromMap(e)));
}
