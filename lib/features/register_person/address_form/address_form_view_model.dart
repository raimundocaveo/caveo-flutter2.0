import '../../../models/zip_code.dart';
import 'address_form_view.dart';

abstract class AddressFormViewModelDelegate {
  void updateCity(String? city);
  void updateNeighborhood(String? neighborhood);
  void updateStreet(String? street);
  void updateState(String? state);
}

class AddressFormViewModel extends AddressFormViewModelProtocol {
  final ZipCode? zipCode;
  final AddressFormViewModelDelegate delegate;

  AddressFormViewModel({
    this.zipCode,
    this.cityErrorText,
    this.stateErrorText,
    this.streetErrorText,
    this.neighborhoodErrorText,
    required this.delegate,
  });

  @override
  final String? cityErrorText;

  @override
  final String? neighborhoodErrorText;

  @override
  final String? streetErrorText;

  @override
  final String? stateErrorText;

  @override
  String get street => zipCode?.streetName ?? '';

  @override
  String get neighborhood => zipCode?.neighborhood ?? '';

  @override
  String get state => zipCode?.uf ?? 'UF';

  @override
  String get city => zipCode?.localName ?? '';

  @override
  void updateCity(String? city) {
    delegate.updateCity(city);
  }

  @override
  void updateNeighborhood(String? neighborhood) {
    delegate.updateNeighborhood(neighborhood);
  }

  @override
  void updateStreet(String? street) {
    delegate.updateStreet(street);
  }

  @override
  void updateState(String? state) {
    delegate.updateState(state);
  }
}
