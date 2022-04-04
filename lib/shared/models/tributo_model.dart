import '../utils/currency_format.dart';
import 'model.dart';

class Tributo extends Model {
  String id;
  String mes;
  String valor;
  int ano;
  String cnpjBeneficiario;
  String codigoBoleto;
  String vencimento;
  String emissor;
  String arquivo;
  bool situacaoPagamentoMedico;

  Tributo(
      {this.id,
      this.mes,
      this.valor,
      this.ano,
      this.cnpjBeneficiario,
      this.codigoBoleto,
      this.vencimento,
      this.emissor,
      this.arquivo,
      this.situacaoPagamentoMedico});

  String get valorFormatado {
    return CurrencyFormat.money(double.parse(valor));
  }

  Tributo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    mes = json['mes'];
    ano = json['ano'];
    valor = json['valor'];
    emissor = json['emissor'];
    arquivo = json['arquivo'];
    vencimento = json['vencimento'];
    cnpjBeneficiario = json['cnpj_beneficiario'];
    codigoBoleto = json['codigo_boleto'];
    situacaoPagamentoMedico = json['situacao_pagamento_medico'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['mes'] = mes;
    data['ano'] = ano;
    data['valor'] = valor;
    data['emissor'] = emissor;
    data['arquivo'] = arquivo;
    data['vencimento'] = vencimento;
    data['cnpj_beneficiario'] = cnpjBeneficiario;
    data['codigo_boleto'] = codigoBoleto;
    data['situacao_pagamento_medico'] = situacaoPagamentoMedico;
    return data;
  }
}
