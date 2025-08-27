class ApiEnterpriseAddress {
  final String street;
  final String number;
  final String complement;
  final String city;
  final String neighborhood;
  final String state;
  final String zipCode;

  ApiEnterpriseAddress({
    required this.street,
    required this.number,
    required this.complement,
    required this.city,
    required this.neighborhood,
    required this.state,
    required this.zipCode,
  });

  factory ApiEnterpriseAddress.fromJson(Map<String, dynamic> json) {
    return ApiEnterpriseAddress(
      street: json['address']?['street'] ?? '',
      number: json['address']?['number'] ?? '',
      complement: json['address']?['complement'] ?? '',
      city: json['address']?['city'] ?? '',
      neighborhood: json['address']?['neighborhood'] ?? '',
      state: json['address']?['uf'] ?? '',
      zipCode: json['address']?['zipCode'] ?? '',
    );
  }
}

class ApiConsultEnterpriseActivity {
  final String code;
  final String description;

  ApiConsultEnterpriseActivity({
    required this.code,
    required this.description,
  });

  factory ApiConsultEnterpriseActivity.fromJson(Map<String, dynamic>? json) {
    return ApiConsultEnterpriseActivity(
      code: json?['mainActivityCode'] ?? '',
      description: json?['mainActivityDescription'] ?? '',
    );
  }
}

class ApiConsultEnterpriseListActivity {
  final List<ApiConsultEnterpriseActivity> activities;

  ApiConsultEnterpriseListActivity({required this.activities});

  factory ApiConsultEnterpriseListActivity.fromJson(List<dynamic> json) {
    List<ApiConsultEnterpriseActivity> activities = json
        .map((activity) => ApiConsultEnterpriseActivity.fromJson(
            activity as Map<String, dynamic>))
        .toList();
    return ApiConsultEnterpriseListActivity(activities: activities);
  }
}

class ApiConsultEnterpriseData {
  final String name;
  final String documentNumber;
  final ApiConsultEnterpriseActivity principalActivities;
  final ApiEnterpriseAddress address;

  ApiConsultEnterpriseData({
    required this.name,
    required this.principalActivities,
    required this.address,
    required this.documentNumber,
  });

  factory ApiConsultEnterpriseData.fromJson(Map<String, dynamic> json) {
    return ApiConsultEnterpriseData(
      name: json['legalName'] ?? '',
      principalActivities: ApiConsultEnterpriseActivity.fromJson(
        json,
      ),
      address: ApiEnterpriseAddress.fromJson(json),
      documentNumber: json['cnpj'] ?? '',
    );
  }
}
