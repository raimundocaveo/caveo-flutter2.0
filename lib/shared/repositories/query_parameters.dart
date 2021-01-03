class QueryParameters {
  Map<String, dynamic> params = {};

  void operator [](String s) => params[s];
  void operator []=(String key, String value) {
    params[key] = value;
  }

  bool equals(QueryParameters other) {
    if(other == null) return this.params == null;
    return this.params.entries.toString() == other.params.entries.toString();
  }

  String formatted() {
    if (this.params.entries != null) {
      return params.entries
          .map((e) => "${e.key}=${e.value}")
          .toList()
          .join("&");
    }
    return "";
  }

  length() {
    if (this.params != null && params.keys.isNotEmpty) {
      return params.keys.length;
    }
    return 0;
  }

  clear() {
    params = {};
  }

  @override
  toString() {
    final str = formatted();
    return "Query Parameters:: $str // $params";
  }

  QueryParameters({this.params});
}
