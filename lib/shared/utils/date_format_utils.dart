import 'package:caveo/shared/utils/string_utils.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class DateFormatUtils {
  static String dMMMY(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return DateFormat.yMMMMd("pt-BR").format(dateTime).toString();
  }

  static String yMMMMd(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return DateFormat.yMMMMd("pt-BR").format(dateTime).toString();
  }

  static String yMMMM(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return StringUtils.capitalize(DateFormat.yMMMM("pt-BR").format(dateTime).toString());
  }

  static String yM(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return StringUtils.capitalize(DateFormat.yM("pt-BR").format(dateTime).toString());
  }

  static String yMd(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return DateFormat.yMd("pt-BR").format(dateTime).toString();
  }

  static String month(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return StringUtils.capitalize(DateFormat.MMMM("pt-BR").format(dateTime).toString());
  }

  static String monthAbbr(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return StringUtils.capitalize(DateFormat.MMM("pt-BR").format(dateTime).toString());
  }

  static String year(String date) {
    initializeDateFormatting("pt-BR");
    DateTime dateTime = DateTime.parse(date);
    return DateFormat.y("pt-BR").format(dateTime).toString();
  }
}
