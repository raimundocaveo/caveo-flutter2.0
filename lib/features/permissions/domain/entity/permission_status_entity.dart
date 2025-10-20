class PermissionEntity {
  final PermissionType type;
  final bool statusPermanentlyDenied;
  final bool statusGranted;

  PermissionEntity({
    required this.type,
    required this.statusPermanentlyDenied,
    required this.statusGranted,
  });
}

enum PermissionType {
  location,
  activity,
}
