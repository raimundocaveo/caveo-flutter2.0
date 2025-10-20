import 'package:sentry_flutter/sentry_flutter.dart';

import '../../models/agency_bank.dart';
import '../../support/extensions/string_formatter.dart';
import '../../support/extensions/string_validations.dart';
import 'bank_item/bank_item_view.dart';
import 'bank_item/bank_item_view_model.dart';
import 'select_bank_view_controller.dart';
import 'use_cases/get_banks_use_case.dart';

class SelectBankViewModel extends SelectBankProtocol implements BankItemViewModelDelegate {
  bool _isLoading = false;
  String _bankName = '';
  final _agenciesBanks = List<AgencyBank>.empty(growable: true);

  final GetBanksUseCaseProtocol getBanksUseCase;

  SelectBankViewModel({required this.getBanksUseCase});

  @override
  void filterBank(String bankName) {
    _bankName = bankName;
    notifyListeners();
  }

  @override
  bool get isLoading => _isLoading;

  @override
  void loadContent() {
    _setIsLoading(true);
    getBanksUseCase.execute(
      success: (banks) {
        _agenciesBanks.addAll(banks);
        _setIsLoading(false);
      },
      failure: (error) async {
        await Sentry.captureMessage('Erro ao buscar bancos: ${error.description}');
        onFailureBanks?.call(error.description);
      },
    );
  }

  @override
  List<BankItemViewModelProtocol> get bankItemViewModels {
    return _filteredList.map((agencyBank) {
      return BankItemViewModel(
        agencyBank: agencyBank,
        bankItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void didTapBank(AgencyBank agencyBank) {
    onTapAgencyBank?.call(agencyBank);
  }

  List<AgencyBank> get _filteredList {
    return _agenciesBanks.where(_isFindedItem).toList();
  }

  bool _isFindedItem(AgencyBank agencyBank) {
    var expression = '';

    if (_bankName.isNumeric) {
      expression = agencyBank.code;
    } else {
      expression = agencyBank.name;
    }
    return expression.accentRemoval().contains(_bankName.accentRemoval());
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
