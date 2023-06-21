import 'agency_bank.dart';

class AllAgenciesBanks {
  List<AgencyBank> agenciesBanks;

  AllAgenciesBanks.fromMap(Map<String, dynamic> map)
      : agenciesBanks = List<AgencyBank>.from(map['']?.map((agency) => AgencyBank.fromMap(agency)));
}
