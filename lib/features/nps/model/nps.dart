class Nps {
  final int id;
  final String type;
  final bool show;

  Nps({
    required this.id,
    required this.type,
    required this.show,
  });

  Nps.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        type = map['type'],
        show = map['show'];
}
