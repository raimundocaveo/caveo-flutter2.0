enum KycProcessStatus { authorized, pending, notAuthorized }

extension KycProcessStatusExtension on KycProcessStatus {
  static KycProcessStatus fromString(String value) {
    switch (value) {
      case 'authorized':
        return KycProcessStatus.authorized;
      case 'pending':
        return KycProcessStatus.pending;
      case 'not_authorized':
        return KycProcessStatus.notAuthorized;
      default:
        throw ArgumentError('Invalid status: $value');
    }
  }
}
