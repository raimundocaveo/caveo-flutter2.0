class EnterpriseSession {
  String? enterpriseId;
  String? enterpriseName;
  String? commercialName;
  bool? hasBank;

  EnterpriseSession.fromMap(Map<String, dynamic> map)
      : enterpriseId = map['id'].toString(),
        enterpriseName = map['name'],
        commercialName = map['commercialName'],
        hasBank = map['omieCash'].isNotEmpty;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterpriseId': enterpriseId,
      'enterpriseName': enterpriseName,
      'commercialName': commercialName,
      'hasBank': hasBank,
    };
  }
}
