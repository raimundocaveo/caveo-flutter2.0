abstract class Model {
  String? id;

  Model();
  Model.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson();
}

//TODO: ainda tem dependencia do código legado, quando fatorarmos mexemos nisso
abstract class BaseType extends Model {
  String? description;
  String get iconPath;

  BaseType({this.description});

  @override
  Map<String, dynamic> toJson();
}
