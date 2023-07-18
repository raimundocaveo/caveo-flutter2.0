import 'package:flutter/material.dart';

const Color zeroColor = Color(0xFFCBD1DC);
const Color faturadoColor = Color(0xff13d38e);
const Color naoFaturadoColor = Color(0xfff8b250);

class FaturamentoAnalyticsMes {
//   String mes;
//   String ano;
//   double valor;
//   double qtdeServico;

//   FaturamentoAnalyticsMes.fromJson(Map<String, dynamic> json) {
//     mes = json['mes'].toString().padLeft(2,'0') ?? '';
//     ano = json['ano'].toString() ?? '';
//     valor = double.parse(json['valor'].toString());
//     qtdeServico = json['qtde_servico'] != null ? double.parse(json['qtde_servico'].toString()) : 0;
//   }

//   num get qtde_servico => null;

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['ano'] = this.ano;
//     data['mes'] = this.mes;
//     data['valor'] = this.valor;
//     data['qtde_servico'] = this.qtdeServico;
//     return data;
//   }

//   String get formattedMonth {
//     print('PASSOU AQUI $ano-$mes-01');
//     // return DateFormatUtils.yM("01");
//     return DateFormatUtils.yMMMM('$ano-$mes-01');
//   }
// }

// class FaturamentoAnalytics extends Model {
//   List<FaturamentoAnalyticsMes> faturado;
//   List<FaturamentoAnalyticsMes> naoFaturado;

//   FaturamentoAnalytics({this.faturado});

//   double get totalGeral {
//     return (this.totalFaturado + this.totalNaoFaturado);
//   }

//   String get totalGeralFormatado {
//     return CurrencyFormat.money(this.totalGeral);
//   }

//   double get totalFaturado {
//     return this._sumValues(faturado);
//   }
//   double get totalFaturadoQtde {
//     return this._sumQty(faturado);
//   }

//   String get totalFaturadoFormatado {
//     return CurrencyFormat.money(this.totalFaturado);
//   }

//   double get totalNaoFaturado {
//     return this._sumValues(naoFaturado);
//   }

//   double get totalNaoFaturadoQtde {
//     return this._sumQty(naoFaturado);
//   }

//   String get totalNaoFaturadoFormatado {
//     return CurrencyFormat.money(this.totalNaoFaturado);
//   }

//   double _sumValues(List<FaturamentoAnalyticsMes> values) {
//     if (values == null || values.length == 0) return 0;

//     double sum = 0;

//     values.forEach((element) {
//       if (element != null && element is FaturamentoAnalyticsMes) {
//         sum += element.valor;
//       }
//     });

//     return sum;
//   }

//   double _sumQty(List<FaturamentoAnalyticsMes> values) {
//     if (values == null || values.length == 0) return 0;

//     double sum = 0;

//     values.forEach((element) {
//       if (element != null && element is FaturamentoAnalyticsMes) {
//         sum += element.qtdeServico;
//       }
//     });

//     return sum;
//   }

//   List<ChartData> get faturamentoGeralChartData {

//     final data = <ChartData>[];

//     // if (this.totalGeral == 0) {
//     if((this.totalFaturadoQtde + this.totalNaoFaturadoQtde) ==0 ) {
//       data.add(new ChartData(title: "Faturado", value: 1, color: zeroColor));
//     } else {
//       // 2021-01-25: grafico passou a ser feito considerando a qtde de servicos faturado vs nao faturado
//       //if (this.totalFaturado > 0) data.add(new ChartData(title: "Faturado", value: this.totalFaturado, color: faturadoColor));
//       //if (this.totalNaoFaturado > 0) data.add(new ChartData(title: "Não faturado", value: this.totalNaoFaturado, color: naoFaturadoColor));
//       if (this.totalFaturadoQtde > 0) data.add(new ChartData(title: "Faturado", value: this.totalFaturadoQtde, color: faturadoColor));
//       if (this.totalNaoFaturadoQtde > 0) data.add(new ChartData(title: "Não faturado", value: this.totalNaoFaturadoQtde, color: naoFaturadoColor));
//     }

//     return data;
//   }

//   List<ChartData> get faturamentoPorMesChartData {
//     final data = <ChartData>[];

//     if (this.totalFaturado > 0) {
//       this.faturado.forEach((element) {
//         data.add(new ChartData(title: element.formattedMonth, value: element.valor, color: faturadoColor));
//       });
//     }

//     return data;
//   }

//   FaturamentoAnalytics.fromJson(Map<String, dynamic> json) {

//     faturado = <FaturamentoAnalyticsMes>[];
//     naoFaturado = <FaturamentoAnalyticsMes>[];
//     if (json['faturado'] != null) {

//       json['faturado'].forEach((v) {
//         faturado.add(new FaturamentoAnalyticsMes.fromJson(v));
//       });
//     }

//     if (json['nao_faturado'] != null) {

//       json['nao_faturado'].forEach((v) {
//         naoFaturado.add(new FaturamentoAnalyticsMes.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.faturado != null) {
//       data['faturado'] = this.faturado.map((v) => v.toJson()).toList();
//     }

//     if (this.naoFaturado != null) {
//       data['nao_faturado'] = this.naoFaturado.map((v) => v.toJson()).toList();
//     }

//     return data;
//   }
}
