import '../../../models/agency_bank.dart';
import 'bank_item_view.dart';

abstract class BankItemViewModelDelegate {
  void didTapBank(AgencyBank agencyBank);
}

class BankItemViewModel extends BankItemViewModelProtocol {
  final BankItemViewModelDelegate bankItemViewModelDelegate;
  final AgencyBank agencyBank;

  BankItemViewModel({
    required this.agencyBank,
    required this.bankItemViewModelDelegate,
  });

  @override
  String get bankCode => agencyBank.code ?? '';

  @override
  String get bankName => agencyBank.name ?? '';

  @override
  void didTapBank() {
    bankItemViewModelDelegate.didTapBank(agencyBank);
  }
}
