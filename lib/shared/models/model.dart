abstract class Model {
  String? id;

  Model();
  Model.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson();
}

abstract class BaseType extends Model {
  String? description;
  String get iconPath;

  BaseType({this.description});

  @override
  Map<String, dynamic> toJson() {
    throw UnimplementedError();
  }
}
