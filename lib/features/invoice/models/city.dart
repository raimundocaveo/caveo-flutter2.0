class City {
  final int id;
  final String name;
  final String code;
  final String uf;
  final int stateId;

  City.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        name = map['name'],
        code = map['ibgeCode'],
        stateId = map['stateId'],
        uf = map['uf'];

  static List<City> fromMaps(List<dynamic> maps) {
    return maps.map((map) => City.fromMap(map)).toList();
  }
}
