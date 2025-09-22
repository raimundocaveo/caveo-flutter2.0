import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/invoice.dart';
import '../../../support/utils/constants.dart';
import '../components/city_item/city_item_view.dart';
import '../components/city_item/city_item_view_model.dart';
import '../components/dropdown_state/dropdown_state_view.dart';
import '../components/dropdown_state/dropdown_state_view_model.dart';
import '../models/city.dart';
import '../models/state.dart';
import '../use_cases/get_city_by_state_use_case.dart';
import '../use_cases/get_states_use_case.dart';
import 'invoice_address_search_view_controller.dart';

class InvoiceAddressSearchViewModel extends InvoiceAddressSearchProtocol
    implements DropdownStateViewModelDelegate, CityItemViewModelDelegate {
  bool _isLoading = false;
  State? _state;
  String _city = '';

  final _states = List<State>.empty(growable: true);
  final _cities = List<City>.empty(growable: true);

  final Invoice invoice;
  final Localization l10n;
  final GetStatesUseCaseProtocol getStatesUseCase;
  final GetCityByStateUseCaseProtocol getCityByStateUseCase;

  InvoiceAddressSearchViewModel({
    required this.invoice,
    required this.l10n,
    required this.getStatesUseCase,
    required this.getCityByStateUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  DropdownStateViewModelProtocol get dropdownStateViewModel {
    return DropdownStateViewModel(states: _states, delegate: this);
  }

  @override
  List<CityItemViewModelProtocol> get citiesItemsViewModels {
    return _cities.map((city) {
      return CityItemViewModel(city: city, delegate: this);
    }).toList();
  }

  @override
  void updateCity(String? city) {
    _city = city ?? '';

    Future.delayed(const Duration(seconds: 1), _getCities);
  }

  @override
  void updateDropdownState(State? state) {
    _state = state;
  }

  @override
  void didTapCity(City city) {
    invoice.cityServiceProvisionId = city.id;

    onTapNextStep?.call(invoice);
  }

  @override
  void loadContent() {
    _setLoading(true);
    getStatesUseCase.execute(
      success: (states) {
        if (_states.isNotEmpty) _states.clear();
        _states.addAll(states);
        _state = states.elementAt(Constants.saoPauloPositionList);

        _setLoading(false);
      },
      failure: (_) {
        onFailureGetStates?.call();
      },
    );
  }

  void _getCities() {
    getCityByStateUseCase.execute(
      city: _city,
      uf: '${_state?.id}',
      success: (cities) {
        if (_cities.isNotEmpty) _cities.clear();
        _cities.addAll(cities);
        notifyListeners();
      },
      failure: (_) {
        onFailureGetCities?.call();
      },
    );
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
