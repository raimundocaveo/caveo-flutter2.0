import 'package:lucid_validation/lucid_validation.dart';

class InvoiceAmoutValidator extends LucidValidator<double> {
  InvoiceAmoutValidator() {
    ruleFor((amount) => amount, key: 'amount').must(
      (amount) => amount > 0.99,
      'Valor da nota fiscal deve ser maior que zero.',
      'amount',
    );
  }
}
