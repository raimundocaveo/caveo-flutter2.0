import 'package:caveo/shared/utils/currency_format.dart';
import 'package:flutter/material.dart';

class ChartData {
  final String title;
  final double value;
  final Color color;

  ChartData({this.title, this.value, this.color});

  String get valueCurrency {
    return CurrencyFormat.money(this.value);
  }

}