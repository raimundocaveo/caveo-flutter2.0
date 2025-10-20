import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'string_utils.dart';

class DateFormatUtils {
  static String? dMMMY(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);
      return DateFormat.yMMMMd('pt-BR').format(dateTime).toString();
    } on Exception catch (e, stackTrace) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? yMMMMd(String? date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date ?? '');
      return DateFormat.yMMMMd('pt-BR').format(dateTime).toString();
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? yMMMM(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);
      return StringUtils.capitalize(DateFormat.yMMMM('pt-BR').format(dateTime).toString());
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? yM(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);
      return StringUtils.capitalize(DateFormat.yM('pt-BR').format(dateTime).toString());
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? yMd(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);
      return DateFormat.yMd('pt-BR').format(dateTime).toString();
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? month(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);
      return StringUtils.capitalize(DateFormat.MMMM('pt-BR').format(dateTime).toString());
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? monthAbbr(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);

      return StringUtils.capitalize(DateFormat.MMM('pt-BR').format(dateTime).toString());
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  static String? year(String date) {
    try {
      initializeDateFormatting('pt-BR');
      final dateTime = DateTime.parse(date);
      return DateFormat.y('pt-BR').format(dateTime).toString();
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }
}
