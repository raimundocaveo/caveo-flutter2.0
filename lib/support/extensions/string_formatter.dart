import 'package:intl/intl.dart';

import 'date_time_formatter.dart';

extension StringFormatter on String {
  String capitalized() {
    return replaceFirst(this[0], this[0].toUpperCase());
  }

  String fromDateFormatted() {
    final dateTime = DateTime.parse(this);
    final formatter = DateFormat('dd/MM/yyyy', 'pt_BR');

    return formatter.format(dateTime);
  }

  String monthFromDateFormatted() {
    final dateTime = DateTime.parse(this);
    final month = dateTime.monthName();

    return month;
  }

  String yearFromDateFormatted() {
    final dateTime = DateTime.parse(this);

    return dateTime.year.toString();
  }

  String accentRemoval() {
    var letter = this;

    const withAccents = 'àáâãäåòóôõöøèéêëðçìíîïùúûüñšÿýž';
    const withoutAccents = 'aaaaaaooooooeeeeeciiiiuuuunsyyz';

    for (var i = 0; i < withAccents.length; i++) {
      letter = letter.toLowerCase().replaceAll(withAccents[i], withoutAccents[i]);
    }

    return letter;
  }

  double moneyToDouble() {
    final regex = RegExp(r'[R$]');
    var valueWithout = replaceAll(regex, '');
    valueWithout = valueWithout.replaceAll('.', '').replaceAll(',', '.');

    return double.parse(valueWithout);
  }
}
