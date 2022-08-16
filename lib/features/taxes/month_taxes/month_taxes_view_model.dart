import '../../../models/total.dart';
import '../components/month_tax_total/month_tax_total_view.dart';
import '../components/month_tax_total/month_tax_total_view_model.dart';
import '../components/tax_item/tax_item_view.dart';
import '../components/tax_item/tax_item_view_model.dart';
import 'month_taxes_view_controller.dart';

class MonthTaxesViewModel extends MonthTaxesProtocol {
  @override
  String get year => '2022';

  @override
  String get month => 'Janeiro';

  @override
  String get monthStatus => 'Pago';

  @override
  List<TaxItemViewModelProtocol> get taxViewModels {
    return [
      TaxItemViewModel(),
      TaxItemViewModel(),
      TaxItemViewModel(),
      TaxItemViewModel(),
      TaxItemViewModel(),
      TaxItemViewModel(),
    ];
  }

  @override
  MonthTaxTotalViewModelProtocol get totalTaxesViewModel {
    return MonthTaxTotalViewModel(total: Total.fromMap({'currency': 'R\$', 'value': 3360.0}));
  }

  @override
  MonthTaxTotalViewModelProtocol get totalTaxesPaidViewModel {
    return MonthTaxTotalViewModel(total: Total.fromMap({'currency': 'R\$', 'value': 3360.0}));
  }

  @override
  MonthTaxTotalViewModelProtocol get totalTaxesUnpaidViewModel {
    return MonthTaxTotalViewModel(total: Total.fromMap({'currency': 'R\$', 'value': 0.0}));
  }

  @override
  void didTapMonthSelector() {
    // TODO: implement didTapMonthSelector
  }

  @override
  void didTapUpdateStatus() {
    // TODO: implement didTapUpdateStatus
  }
}
