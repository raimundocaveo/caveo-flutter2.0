class ForceUpdate {
  bool requerid;
  String version;

  ForceUpdate.fromMap(Map<String, dynamic> map)
      : requerid = map['required'],
        version = map['version'];
}
