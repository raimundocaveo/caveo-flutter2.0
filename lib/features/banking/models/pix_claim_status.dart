// ignore: constant_identifier_names
enum PixClaimStatusEnum { concluded, pending_confirmation, not_initialized, failed }

extension PixClaimStatusExtension on PixClaimStatusEnum {
  static PixClaimStatusEnum fromString(String value) {
    switch (value) {
      case 'concluded':
        return PixClaimStatusEnum.concluded;
      case 'pending_confirmation':
        return PixClaimStatusEnum.pending_confirmation;
      case 'not_initialized': 
        return PixClaimStatusEnum.not_initialized;
      case 'failed': 
        return PixClaimStatusEnum.failed;
      default:
        throw ArgumentError('Invalid status: $value');
    }
  }
}
