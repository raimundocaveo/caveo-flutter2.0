import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_coordinates.freezed.dart';
part 'user_coordinates.g.dart';

@unfreezed
class UserCoordinates with _$UserCoordinates {
  factory UserCoordinates({
    required double latitude,
    required double longitude,
  }) = _UserCoordinates;

  factory UserCoordinates.fromJson(Map<String, dynamic> json) => _$UserCoordinatesFromJson(json);
}