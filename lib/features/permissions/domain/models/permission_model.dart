import 'package:freezed_annotation/freezed_annotation.dart';

part 'permission_model.freezed.dart';
part 'permission_model.g.dart';

@freezed
sealed class PermissionModel with _$PermissionModel {
  const factory PermissionModel({
    required String title,
    required String description,
    required bool isGranted,
    required bool isRequired,
    required bool isOpenSettingsRequired,
  }) = _PermissionModel;

  factory PermissionModel.fromJson(Map<String, dynamic> json) => _$PermissionModelFromJson(json);
}