import '../../support/extensions/general_extensions.dart';

class QueryParameters {
  Map<String, dynamic>? params = {};

  QueryParameters({this.params});

  void operator [](String s) => params![s];
  void operator []=(String key, String value) {
    params![key] = value;
  }

  bool equals(QueryParameters other) {
    if (other.isNull()) return params == null;
    return params!.entries.toString() == other.params!.entries.toString();
  }

  String formatted() {
    return params!.entries.map((e) => '${e.key}=${e.value}').toList().join('&');
  }

int length() {
  if (params != null) {
    if (params!.keys.isNotEmpty) {
      return params!.keys.length;
    }
  }
  return 0;
}


  void clear() {
    params = {};
  }

  @override
  String toString() {
    final str = formatted();
    return 'Query Parameters:: $str // $params';
  }
}
