class SugestaoServico {
  int id;
  String name;

  SugestaoServico(this.id, this.name);

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = name;
  }

  SugestaoServico.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['title'].toString();
  }
}
