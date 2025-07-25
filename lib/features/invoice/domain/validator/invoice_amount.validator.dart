import 'package:lucid_validation/lucid_validation.dart';

class InvoiceAmoutValidator extends LucidValidator<double> {
  InvoiceAmoutValidator() {
    ruleFor((amount) => amount, key: 'amount').must(
      (amount) => amount >= 0,
      'Valor da nota fiscal não pode ser negativo',
      'amount',
    );
  }
}
