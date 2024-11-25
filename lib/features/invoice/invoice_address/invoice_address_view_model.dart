import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/invoice.dart';
import '../../../support/enums/address_mode.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/extensions/string_validations.dart';
import '../use_cases/get_city_by_state_use_case.dart';
import '../use_cases/get_state_use_case.dart';
import 'invoice_address_view_controller.dart';

class InvoiceAddressViewModel extends InvoiceAddressProtocol {
  bool _isLoading = false;
  String _city = '';
  String _state = '';
  AddressMode _addressMode = AddressMode.current;

  final Invoice invoice;
  final Localization l10n;
  final GetStateUseCaseProtocol getStateUseCase;
  final GetCityByStateUseCaseProtocol getCityByStateUseCase;

  InvoiceAddressViewModel({
    required this.invoice,
    required this.l10n,
    required this.getStateUseCase,
    required this.getCityByStateUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isButtonDisabled => false;

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get clientCity => '$_city - $_state';

  @override
  AddressMode get radioState => _addressMode;

  @override
  bool get isForbiddenToChangeInvoiceAddress =>
      _isForbiddenToChangeInvoiceAddress(
          _city, invoice.enterprise?.documentNumber);

  @override
  void didTapNextStep() {
    if (_addressMode == AddressMode.current) {
      onTapNextStep?.call(invoice);
    } else {
      onFailureInvoiceAddress?.call(invoice);
    }
  }

  @override
  void loadContent() {
    _setLoading(true);
    _getState();
  }

  String get _clientUf => invoice.client?.uf ?? '';

  String get _clientCity => invoice.client?.city ?? '';

  void _getState() {
    getStateUseCase.execute(
      uf: _clientUf,
      success: (state) {
        _getCityByState(state.id);
      },
      failure: (error) {
        onFailureInvoiceAddress?.call(invoice);
      },
    );
  }

  void _getCityByState(int stateId) {
    getCityByStateUseCase.execute(
      city: _clientCity,
      uf: stateId.toString(),
      success: (cities) {
        final city = cities.first;

        _city = city.name;
        _state = city.uf;
        invoice.cityServiceProvisionId = city.id;

        _setLoading(false);
      },
      failure: (error) {
        onFailureInvoiceAddress?.call(invoice);
      },
    );
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void didTapRadioButton(AddressMode? mode) {
    _addressMode = mode ?? AddressMode.current;
    notifyListeners();
  }

  bool _isForbiddenToChangeInvoiceAddress(
      String? enterpriseCity, String? enterpriseDocumentNumber) {
    final formatedCity =
        enterpriseCity?.toLowerCase().accentRemoval().removeSpecialCharacters;

    const cities = [
      'belohorizonte',
      'brasilia',
      'dracena',
      'ribeiraopreto',
      'portoalegre',
      'florianopolis',
      'vitoria',
      'cuiaba',
      'joinville',
      'juizdefora'
    ];

    const blockedDocumentNumbers = ['23488224000190'];

    final condition =
        blockedDocumentNumbers.contains(enterpriseDocumentNumber) ||
            cities.contains(formatedCity);

    return condition;
  }
}
