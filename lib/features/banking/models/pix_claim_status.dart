// ignore: constant_identifier_names
enum PixClaimStatusEnum { confirmed, pending, not_initialized }

extension PixClaimStatusExtension on PixClaimStatusEnum {
  static PixClaimStatusEnum fromString(String value) {
    switch (value) {
      case 'confirmed':
        return PixClaimStatusEnum.confirmed;
      case 'pending':
        return PixClaimStatusEnum.pending;
      case 'not_initialized': 
        return PixClaimStatusEnum.not_initialized;
      default:
        throw ArgumentError('Invalid status: $value');
    }
  }
}
