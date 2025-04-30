enum Method { get, put, post, patch, delete }

class Endpoint {
  final String _path;
  String? version;
  dynamic data;
  Method method;
  String? contentType;
  bool? external;
  Map<String, dynamic>? queryParameters;

  Endpoint({
    required String path,
    required this.method,
    this.version,
    this.data,
    this.contentType,
    this.queryParameters,
    this.external,
  }) : _path = path;
  
  String get path {
    if (external == true || version == null) return _path;

    return '/$version$_path';
  }
}
