enum Method { get, put, post, patch, delete }

class Endpoint {
  final String _path;
  String version;
  dynamic data;
  Method method;
  String? contentType;
  Map<String, dynamic>? queryParameters;

  Endpoint({
    required String path,
    required this.method,
    required this.version,
    this.data,
    this.contentType,
    this.queryParameters,
  }) : _path = path;

  String get path => '/$version$_path';
}
