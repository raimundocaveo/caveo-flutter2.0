import '../../../models/client.dart';

class AllClients {
  List<Client> naturalPerson;
  List<Client> legalPerson;

  AllClients.fromMap(Map<String, dynamic> map)
      : naturalPerson = List<Client>.from(map['naturalPerson']?.map((naturalPerson) => Client.fromMap(naturalPerson))),
        legalPerson = List<Client>.from(map['legalPerson']?.map((legalPerson) => Client.fromMap(legalPerson)));
}
