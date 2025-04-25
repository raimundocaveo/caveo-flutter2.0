import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data/models/get_opening_cities_response.dart';

part 'edit_opening_address_model.freezed.dart';

@freezed
class EditOpeningAddressModel with _$EditOpeningAddressModel {
  const factory EditOpeningAddressModel({
    required String openingAddressState,
    required List<OpeningCity> openingCities,
  }) = _EditOpeningAddressModel;
}
