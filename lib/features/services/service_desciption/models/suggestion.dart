class Suggestion {
  final int id;
  final String title;
  final int userId;

  Suggestion.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        title = map['title'],
        userId = map['userId'];

  static List<Suggestion> fromMaps(List<dynamic> typeServiceList) {
    return typeServiceList.map((invoice) {
      return Suggestion.fromMap(invoice);
    }).toList();
  }
}
