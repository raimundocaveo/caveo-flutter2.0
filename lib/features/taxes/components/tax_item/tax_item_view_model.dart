import 'tax_item_view.dart';

class TaxItemViewModel extends TaxItemViewModelProtocol {
  @override
  String get name => 'Nome do tributo';

  @override
  String get date => '01/01/2022';

  @override
  String get value => 'R\$ 1.120,00';

  @override
  String get status => 'Pago';
}
