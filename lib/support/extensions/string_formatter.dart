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

  String fromMoney() {
    final formatter = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return formatter.format(moneyToDouble());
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
      letter =
          letter.toLowerCase().replaceAll(withAccents[i], withoutAccents[i]);
    }

    return letter;
  }

  double moneyToDouble() {
    final regex = RegExp(r'[R$]');
    var valueWithout = replaceAll(regex, '');
    valueWithout = valueWithout.replaceAll('.', '').replaceAll(',', '.');

    return double.parse(valueWithout);
  }

  String formatAsCnpj() {
    return replaceAllMapped(
      RegExp(r'(\d{2})(\d{3})(\d{3})(\d{4})(\d+)'),
      (Match m) => '${m[1]}.${m[2]}.${m[3]}/${m[4]}-${m[5]}',
    );
  }

  String formatAsCep() {
    return replaceAllMapped(RegExp(r'^(\d{2})(\d{3})(\d{3})$'), (match) {
      return '${match[1]}.${match[2]}-${match[3]}';
    });
  }

  String toPhoneNumber() {
    return replaceAllMapped(RegExp(r'^(\d{2})(\d)(\d{4})(\d{4})$'), (match) {
      return '(${match[1]}) ${match[2]} ${match[3]}-${match[4]}';
    });
  }

  String toCpf() {
    return replaceAllMapped(
      RegExp(r'(\d{3})(\d{3})(\d{3})(\d{2})'),
      (Match m) => '${m[1]}.${m[2]}.${m[3]}-${m[4]}',
    );
  }

  String formatDateString() {
    final date = DateFormat('dd/MM/yyyy').parse(this);

    return '${date.day} DE ${date.shortMonthName.toUpperCase()} ${date.year}';
  }

  String tryFormatDateString() {
    try {
      final date = DateTime.parse(this);
      return date.toFormattedString(DateFormatType.shortDisplay);
    } on Object catch (_) {
      return this;
    }
  }

  int toInteger() {
    return int.tryParse(this) ?? -1;
  }
}
