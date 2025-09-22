class State {
  final int id;
  final String name;
  final String code;
  final String uf;

  State.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        name = map['name'],
        code = map['ibgeCode'],
        uf = map['uf'];

  static List<State> fromMaps(List<dynamic> maps) {
    return maps.map((map) => State.fromMap(map)).toList();
  }
}
