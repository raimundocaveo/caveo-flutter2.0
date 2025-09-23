import 'package:lucid_validation/lucid_validation.dart';

class InvoiceExpectedDateValidator extends LucidValidator<DateTime> {
  InvoiceExpectedDateValidator() {
    ruleFor((date) => date, key: 'issueDate').must(
      (date) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final input = DateTime(date.year, date.month, date.day);
        return input.isAtSameMomentAs(today) || input.isAfter(today);
      },
      'Data de emissão deve ser hoje ou uma data futura',
      'issueDate',
    );
  }
}
