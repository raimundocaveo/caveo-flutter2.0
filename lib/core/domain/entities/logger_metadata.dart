/// Metadata model for structured logging
/// Contains contextual information about log entries
class LoggerMetadata {
  /// User identifier for tracking user-specific logs
  final String? userId;

  /// Resource or component being logged
  final String resource;

  /// Request data associated with the log
  final Map<String, dynamic>? request;

  /// Response data associated with the log
  final Map<String, dynamic>? response;

  /// Additional custom metadata
  final Map<String, dynamic> additionalData;

  const LoggerMetadata({
    this.userId,
    required this.resource,
    this.request,
    this.response,
    this.additionalData = const {},
  });

  /// Creates a copy of this metadata with updated values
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

  /// Converts the metadata to a Map for serialization
  Map<String, dynamic> toMap() {
    return {
      if (userId != null) 'userId': userId,
      'resource': resource,
      if (request != null) 'request': request,
      if (response != null) 'response': response,
      ...additionalData,
    };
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
