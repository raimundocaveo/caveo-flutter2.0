import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data/models/get_opening_cities_response.dart';

part 'edit_opening_address.freezed.dart';

@freezed
class EditOpeningAddress with _$EditOpeningAddress {
  const factory EditOpeningAddress({
    required List<OpeningCity> cities,
  }) = _EditOpeningAddress;
}
