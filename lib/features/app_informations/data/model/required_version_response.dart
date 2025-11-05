import 'package:freezed_annotation/freezed_annotation.dart';

part 'required_version_response.freezed.dart';
part 'required_version_response.g.dart';

@freezed
sealed class RequiredVersionResponse with _$RequiredVersionResponse {
  const factory RequiredVersionResponse({
    required String versionNumber,
    required bool isRequired,
  }) = _RequiredVersionResponse;

  factory RequiredVersionResponse.fromJson(Map<String, dynamic> json) =>
      _$RequiredVersionResponseFromJson(json);
}
