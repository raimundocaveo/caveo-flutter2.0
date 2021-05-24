import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/utils/currency_format.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';

class Tributo extends Model {
  String id;
  Empresa empresa;
  String empresaId;
  Cliente cliente;
  String clienteId;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String descricao;
  String dataEmissao;
  String dataVencimento;
  String dataPagamento;
  double valor;
  double desconto;
  double acrescimo;
  String observacoes;
  String boletoBenefiarioNome;
  String boletoBenefiarioCnpj;
  String boletoBenefiarioEmissor;
  String boletoLinhaDigitavel;
  String arquivo;
  bool isPago;

  String get valorFormatado {
    return CurrencyFormat.money(valor);
  }

  String get mes {
    return dataVencimento != null ? DateFormatUtils.monthAbbr(dataVencimento) : null;
  }

  String get ano {
    return dataVencimento != null ? DateFormatUtils.year(dataVencimento) : null;
  }

  Tributo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    empresa =
        json['empresa'] != null ? new Empresa.fromJson(json['empresa']) : null;
    empresaId = json['empresa_id'];
    cliente =
        json['cliente'] != null ? new Cliente.fromJson(json['cliente']) : null;
    clienteId = json['cliente_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    dataEmissao = json['data_emissao'];
    dataVencimento = json['data_vencimento'];
    dataPagamento = json['data_pagamento'];
    valor = json['valor'];
    desconto = json['desconto'];
    acrescimo = json['acrescimo'];
    observacoes = json['observacoes'];
    boletoBenefiarioNome = json['boleto_benefiario_nome'];
    boletoBenefiarioCnpj = json['boleto_benefiario_cnpj'];
    boletoBenefiarioEmissor = json['boleto_benefiario_emissor'];
    boletoLinhaDigitavel = json['boleto_linha_digitavel'];
    arquivo = json['arquivo'];
    isPago = json['is_pago'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.empresa != null) {
      data['empresa'] = this.empresa.toJson();
    }
    data['empresa_id'] = this.empresaId;
    if (this.cliente != null) {
      data['cliente'] = this.cliente.toJson();
    }
    data['cliente_id'] = this.clienteId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['descricao'] = this.descricao;
    data['data_emissao'] = this.dataEmissao;
    data['data_vencimento'] = this.dataVencimento;
    data['data_pagamento'] = this.dataPagamento;
    data['valor'] = this.valor;
    data['desconto'] = this.desconto;
    data['acrescimo'] = this.acrescimo;
    data['observacoes'] = this.observacoes;
    data['boleto_benefiario_nome'] = this.boletoBenefiarioNome;
    data['boleto_benefiario_cnpj'] = this.boletoBenefiarioCnpj;
    data['boleto_benefiario_emissor'] = this.boletoBenefiarioEmissor;
    data['boleto_linha_digitavel'] = this.boletoLinhaDigitavel;
    data['arquivo'] = this.arquivo;
    data['is_pago'] = this.isPago;
    return data;
  }
}
