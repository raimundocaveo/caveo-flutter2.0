enum PixKeyAuthorizationStatus { authorized, pending, notAuthorized, error }

extension PixKeyAuthorizationStatusExtension on PixKeyAuthorizationStatus {
  static PixKeyAuthorizationStatus fromString(String value) {
    switch (value) {
      case 'authorized':
        return PixKeyAuthorizationStatus.authorized;
      case 'pending':
        return PixKeyAuthorizationStatus.pending;
      case 'not_authorized': 
        return PixKeyAuthorizationStatus.notAuthorized;
      case 'error':
        return PixKeyAuthorizationStatus.error;
      default:
        throw ArgumentError('Invalid status: $value');
    }
  }
}
