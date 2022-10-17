class Request {
  String? resource;
  Map<String, String>? headers;
  dynamic body;

  Request({this.resource, this.headers, this.body});
}
