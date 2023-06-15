class CompanyActivity {
  final String? description;
  final String? code;

  CompanyActivity.fromMap(Map<String, dynamic> map)
      : code = map['code'],
        description = map['text'];
}
