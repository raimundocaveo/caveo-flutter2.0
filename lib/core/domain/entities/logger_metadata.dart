class LoggerMetadata {
  final String? userId;

  final String resource;

  final Map<String, dynamic>? request;

  final Map<String, dynamic>? response;

  final Map<String, dynamic> additionalData;

  const LoggerMetadata({
    this.userId,
    required this.resource,
    this.request,
    this.response,
    this.additionalData = const {},
  });

  LoggerMetadata copyWith({
    String? userId,
    String? resource,
    Map<String, dynamic>? request,
    Map<String, dynamic>? response,
    Map<String, dynamic>? additionalData,
  }) {
    return LoggerMetadata(
      userId: userId ?? this.userId,
      resource: resource ?? this.resource,
      request: request ?? this.request,
      response: response ?? this.response,
      additionalData: additionalData ?? this.additionalData,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{
      if (userId != null) 'userId': userId,
      'resource': resource,
      if (request != null) 'request': request,
      if (response != null) 'response': response,
    };

    for (final entry in additionalData.entries) {
      if (entry.value != null) {
        result[entry.key] = entry.value;
      }
    }

    return result;
  }

  @override
  String toString() {
    return 'LoggerMetadata(userId: $userId, resource: $resource, request: $request, response: $response, additionalData: $additionalData)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoggerMetadata &&
        other.userId == userId &&
        other.resource == resource &&
        other.request == request &&
        other.response == response &&
        other.additionalData == additionalData;
  }

  @override
  int get hashCode {
    return userId.hashCode ^
        resource.hashCode ^
        request.hashCode ^
        response.hashCode ^
        additionalData.hashCode;
  }
}
