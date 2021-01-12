import 'package:caveo/shared/models/chart_data.dart';
import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/utils/currency_format.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:flutter/material.dart';

const Color zeroColor = Color(0xFFCBD1DC);
const Color faturadoColor = Color(0xff13d38e);
const Color naoFaturadoColor = Color(0xfff8b250);

class FaturamentoAnalyticsMes {
  String mes;
  double valor;

  FaturamentoAnalyticsMes.fromJson(Map<String, dynamic> json) {
    mes = json['mes'];
    valor = json['valor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mes'] = this.mes;
    data['valor'] = this.valor;
    return data;
  }

  String get formattedMonth {
    return DateFormatUtils.yM(mes);
  }
}

class FaturamentoAnalytics extends Model {
  List<FaturamentoAnalyticsMes> faturado;
  List<FaturamentoAnalyticsMes> naoFaturado;

  FaturamentoAnalytics({this.faturado});

  double get totalGeral {
    return this.totalFaturado + this.totalNaoFaturado;
  }

  String get totalGeralFormatado {
    return CurrencyFormat.money(this.totalGeral);
  }

  double get totalFaturado {
    return this._sumValues(faturado);
  }

  String get totalFaturadoFormatado {
    return CurrencyFormat.money(this.totalFaturado);
  }

  double get totalNaoFaturado {
    return this._sumValues(naoFaturado);
  }

  String get totalNaoFaturadoFormatado {
    return CurrencyFormat.money(this.totalNaoFaturado);
  }

  double _sumValues(List<FaturamentoAnalyticsMes> values) {
    if (values == null || values.length == 0) return 0;

    double sum = 0;

    values.forEach((element) {
      if (element != null && element is FaturamentoAnalyticsMes) {
        sum += element.valor;
      }
    });

    return sum;
  }

  List<ChartData> get faturamentoGeralChartData {
    final data = new List<ChartData>();

    if (this.totalGeral == 0) {
      data.add(new ChartData(title: "Faturado", value: 1, color: zeroColor));
    } else {
      if (this.totalFaturado > 0)
        data.add(new ChartData(
            title: "Faturado", value: this.totalFaturado, color: faturadoColor));
      if (this.totalNaoFaturado > 0)
        data.add(new ChartData(
            title: "Não faturado", value: this.totalNaoFaturado, color: naoFaturadoColor));
    }

    return data;
  }

  List<ChartData> get faturamentoPorMesChartData {
    final data = new List<ChartData>();

    if (this.totalFaturado > 0) {
      this.faturado.forEach((element) {
        data.add(new ChartData(
            title: element.formattedMonth, value: element.valor, color: faturadoColor));
      });
    }

    return data;
  }

  FaturamentoAnalytics.fromJson(Map<String, dynamic> json) {
    if (json['faturado'] != null) {
      faturado = new List<FaturamentoAnalyticsMes>();
      json['faturado'].forEach((v) {
        faturado.add(new FaturamentoAnalyticsMes.fromJson(v));
      });
    }

    if (json['nao_faturado'] != null) {
      naoFaturado = new List<FaturamentoAnalyticsMes>();
      json['nao_faturado'].forEach((v) {
        naoFaturado.add(new FaturamentoAnalyticsMes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.faturado != null) {
      data['faturado'] = this.faturado.map((v) => v.toJson()).toList();
    }

    if (this.naoFaturado != null) {
      data['nao_faturado'] = this.naoFaturado.map((v) => v.toJson()).toList();
    }

    return data;
  }
}
