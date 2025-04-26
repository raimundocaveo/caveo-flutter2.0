import 'package:flutter/foundation.dart';

import '../../../../data/models/get_opening_cities_response.dart';
import 'company_registration_model.dart';

class CompanyRegistrationNotifier extends ChangeNotifier {
  CompanyRegistrationModel _model;

  CompanyRegistrationNotifier(this._model);

  CompanyRegistrationModel get model => _model;

  void updateOpeningAddressState(String state) {
    _model = _model.copyWith(openingAddressState: state);
    notifyListeners();
  }

  void updateOpeningCities(List<OpeningCity> cities) {
    _model = _model.copyWith(openingCities: cities);
    notifyListeners();
  }

  void updateEnterpriseLegalName(String name) {
    _model = _model.copyWith(enterpriseLegalName: name);
    notifyListeners();
  }

  void updateEnterpriseAddressType(EnterpriseAddressType type) {
    _model = _model.copyWith(enterpriseAddressType: type);
    notifyListeners();
  }

  void updateHasOtherPartners(bool value) {
    _model = _model.copyWith(hasOtherPartners: value);
    notifyListeners();
  }

  void updateHasConfirmedTerms(bool value) {
    _model = _model.copyWith(hasConfirmedTerms: value);
    notifyListeners();
  }
}
