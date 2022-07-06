class MinimumVersion {
  bool isRequired;
  String versionNumber;

  MinimumVersion.fromMap(Map<String, dynamic> map)
      : isRequired = map['required'],
        versionNumber = map['version'];
}
