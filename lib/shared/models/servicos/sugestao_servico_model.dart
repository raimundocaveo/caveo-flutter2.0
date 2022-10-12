class SugestaoServico {
  int? id;
  String? name;

  SugestaoServico(this.id, this.name);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': name,
    };
  }

  SugestaoServico.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    name = map['title'].toString();
  }
}
