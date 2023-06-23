class MedicalDuty {
  final int id;
  final int serviceTypeId;
  final String descriptionHours;

  MedicalDuty.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        serviceTypeId = map['serviceTypeId'],
        descriptionHours = map['description'];
}
