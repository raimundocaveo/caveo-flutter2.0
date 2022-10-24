import '../../../shared/models/cliente_model.dart';

class AllClients {
  List<Cliente> naturalPerson;
  List<Cliente> legalPerson;

  AllClients.fromMap(Map<String, dynamic> map)
      : naturalPerson = List<Cliente>.from(map['naturalPerson']?.map((e) => Cliente.fromJson(e))),
        legalPerson = List<Cliente>.from(map['legalPerson']?.map((e) => Cliente.fromJson(e)));
}
