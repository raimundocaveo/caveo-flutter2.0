abstract class Model {
  String? id;

  Model();
  Model.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson();
}
