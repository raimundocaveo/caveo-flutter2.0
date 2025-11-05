import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_opening_cities_response.freezed.dart';
part 'get_opening_cities_response.g.dart';

@freezed
sealed class GetOpeningCitiesResponse with _$GetOpeningCitiesResponse {
  const factory GetOpeningCitiesResponse.success({
    required List<OpeningCity> cities,
  }) = _GetOpeningCitiesResponse;

  factory GetOpeningCitiesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetOpeningCitiesResponseFromJson(json);
}

enum PropertyType {
  @JsonValue('PHYSICAL_ADDRESS')
  physicalAddress,
  @JsonValue('COWORKING')
  coworking,
  @JsonValue('BOTH')
  both,
}

@freezed
sealed class OpeningCity with _$OpeningCity {
  const factory OpeningCity({
    required int id,
    required String name,
    required bool isSupported,
    required OpeningState state,
    required PropertyType? addressType,
  }) = _OpeningCity;

  factory OpeningCity.fromJson(Map<String, dynamic> json) =>
      _$OpeningCityFromJson(json);
}

@freezed
sealed class CapitalCity with _$CapitalCity {
  const factory CapitalCity({required String name}) = _CapitalCity;

  factory CapitalCity.fromJson(Map<String, dynamic> json) =>
      _$CapitalCityFromJson(json);
}

@freezed
sealed class PriorityCity with _$PriorityCity {
  const factory PriorityCity({
    required int id,
    required String name,
  }) = _PriorityCity;

  factory PriorityCity.fromJson(Map<String, dynamic> json) =>
      _$PriorityCityFromJson(json);
}

@freezed
sealed class OpeningState with _$OpeningState {
  const factory OpeningState({
    required int id,
    required String name,
    required String uf,
    required String isoCode,
    required bool isSupported,
    required CapitalCity capitalCity,
    PriorityCity? priorityCity,
  }) = _OpeningState;

  factory OpeningState.fromJson(Map<String, dynamic> json) =>
      _$OpeningStateFromJson(json);
}
