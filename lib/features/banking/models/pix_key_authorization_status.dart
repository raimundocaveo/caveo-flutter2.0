enum PixKeyAuthorizationStatus { authorized, pending, notAuthorized }

extension PixKeyAuthorizationStatusExtension on PixKeyAuthorizationStatus {
  static PixKeyAuthorizationStatus fromString(String value) {
    switch (value) {
      case 'authorized':
        return PixKeyAuthorizationStatus.authorized;
      case 'pending':
        return PixKeyAuthorizationStatus.pending;
      case 'not_authorized': 
        return PixKeyAuthorizationStatus.notAuthorized;
      default:
        throw ArgumentError('Invalid status: $value');
    }
  }
}
