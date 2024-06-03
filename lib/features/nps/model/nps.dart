class Nps {
  final int id;
  final String event;
  final bool show;

  Nps({
    required this.id,
    required this.event,
    required this.show,
  });

  Nps.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        event = map['event'],
        show = map['show'];
}
