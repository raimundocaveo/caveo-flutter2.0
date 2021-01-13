import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/models/nota_fiscal_modal.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/utils/currency_format.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FormaRecebimento extends Model {
  String id;
  String createdAt;
  String updatedAt;
  Null deletedAt;
  String nome;
  Null icone;

  FormaRecebimento(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.nome,
      this.icone});

  FormaRecebimento.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    nome = json['nome'];
    icone = json['icone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['nome'] = this.nome;
    data['icone'] = this.icone;
    return data;
  }
}

class MeioPagamento extends Model {
  String id;
  String createdAt;
  String updatedAt;
  Null deletedAt;
  String nome;
  String agencia;
  String conta;
  String observacoes;
  String empresa;
  String formaRecebimento;

  MeioPagamento(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.nome,
      this.agencia,
      this.conta,
      this.observacoes,
      this.empresa,
      this.formaRecebimento});

  String get dadosBancarios {
    List<String> values = [];

    if(agencia != null) values.add(agencia);
    if(conta != null) values.add(conta);

    return values.join(" / ");
  }

  MeioPagamento.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    nome = json['nome'];
    agencia = json['agencia'];
    conta = json['conta'];
    observacoes = json['observacoes'];
    empresa = json['empresa'];
    formaRecebimento = json['forma_recebimento'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['nome'] = this.nome;
    data['agencia'] = this.agencia;
    data['conta'] = this.conta;
    data['observacoes'] = this.observacoes;
    data['empresa'] = this.empresa;
    data['forma_recebimento'] = this.formaRecebimento;
    return data;
  }
}

enum FaturaStatus {
  TODOS,
  FATURADO,
  NAO_FATURADO,
  FATURAMENTO_SOLICITADO,
  ERROR_FATURAMENTO,
  CANCELAMENTO_SOLICITADO,
  ERROR_CANCELAMENTO,
  CANCELADO,
  ERROR
}

class FaturaStyle {
  final String statusLabel;
  final String statusStage;
  final IconData icon;
  final Color color;

  FaturaStyle({this.icon, this.color, this.statusLabel, this.statusStage});
}

class Fatura extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String assinante;
  Empresa empresa;
  Cliente cliente;
  String status;
  String descricao;
  double valorServicos;
  String itemListaServico;
  String codigoTributarioMunicipio;
  String codigoCnae;
  FormaRecebimento formaRecebimento;
  MeioPagamento meioPagamento;
  String dataEmissao;
  String dataVencimento;
  String dataPagamento;
  String observacoes;
  String motivo;
  bool efetiva;
  int servicosCount;
  String formaRecebimentoId;
  String empresaId;
  String clienteId;
  String meioPagamentoId;
  List<Servico> servicos;
  NotaFiscal notaFiscal;
  String urlDownloadInvoice;

  Fatura(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.assinante,
      this.empresa,
      this.cliente,
      this.status,
      this.descricao,
      this.valorServicos,
      this.itemListaServico,
      this.codigoTributarioMunicipio,
      this.codigoCnae,
      this.formaRecebimento,
      this.meioPagamento,
      this.dataEmissao,
      this.dataVencimento,
      this.dataPagamento,
      this.observacoes,
      this.motivo,
      this.efetiva,
      this.servicosCount,
      this.formaRecebimentoId,
      this.empresaId,
      this.clienteId,
      this.meioPagamentoId,
      this.servicos,
      this.notaFiscal,
      this.urlDownloadInvoice});

  String get dataEmissaoFormatada {
    return DateFormatUtils.yMMMMd(dataEmissao);
  }

  String get dataVencimentoFormatada {
    return DateFormatUtils.yMMMMd(dataVencimento);
  }

  String get valorServicosFormatado {
    return CurrencyFormat.money(valorServicos);
  }

  String get formattedCountServicos {
    return "${servicos.length} serviços";
  }

  String get urlDownloadNotaXML {
    return this.notaFiscal != null ? this.notaFiscal.urlDownloadXml : null;
  }

  String get urlDownloadNotaPDF {
    return this.notaFiscal != null ? this.notaFiscal.urlDownloadPdf : null;
  }

  bool get hasNotaFiscal {
    return this.notaFiscal != null;
  }

  bool get isNotaAutorizada {
    return this.hasNotaFiscal && this.notaFiscal.nfseStatus == "AUTORIZADO";
  }

  bool get isFaturado {
    return statusEnum == FaturaStatus.FATURADO;
  }

  bool get isCancelado {
    return statusEnum == FaturaStatus.CANCELADO;
  }

  int get servicosLength {
    return servicosCount != null ? servicosCount : (servicos != null ? servicos.length : 0);
  }

  bool get isPendente {
    return [
      FaturaStatus.FATURAMENTO_SOLICITADO,
      FaturaStatus.CANCELAMENTO_SOLICITADO,
    ].contains(statusEnum);
  }

  bool get isError {
    return [
      FaturaStatus.ERROR_CANCELAMENTO,
      FaturaStatus.ERROR,
    ].contains(statusEnum);
  }

  String get mensagemError {
    return isError ? motivo : null;
  }

  FaturaStatus get statusEnum {
    switch (status) {
      case "FATURADO":
        return FaturaStatus.FATURADO;
      case "NAO_FATURADO":
        return FaturaStatus.NAO_FATURADO;
      case "FATURAMENTO_SOLICITADO":
        return FaturaStatus.FATURAMENTO_SOLICITADO;
      case "CANCELAMENTO_SOLICITADO":
        return FaturaStatus.CANCELAMENTO_SOLICITADO;
      case "ERROR_FATURAMENTO":
        return FaturaStatus.ERROR_FATURAMENTO;
      case "ERROR_CANCELAMENTO":
        return FaturaStatus.ERROR_CANCELAMENTO;
      case "CANCELADO":
        return FaturaStatus.CANCELADO;
      case "ERROR":
        return FaturaStatus.ERROR;
      default:
        return FaturaStatus.NAO_FATURADO;
    }
  }

  String get statusLabel {
    switch (status) {
      case "FATURADO":
        return "Faturado";
      case "NAO_FATURADO":
        return "Não faturado";
      case "FATURAMENTO_SOLICITADO":
        return "Faturamento solicitado";
      case "CANCELAMENTO_SOLICITADO":
        return "Cancelamento solicitado";
      case "ERROR_FATURAMENTO":
        return "Erro no faturamento";
      case "ERROR_CANCELAMENTO":
        return "Erro no cancelamento";
      case "CANCELADO":
        return "Cancelado";
      case "ERROR":
        return "Error";
      default:
        return "Não definido";
    }
  }

  FaturaStyle get style {
    switch (statusEnum) {
      case FaturaStatus.FATURADO:
        return FaturaStyle(icon: Icons.check_circle, color: Color(0xFF12C869));
      case FaturaStatus.FATURAMENTO_SOLICITADO:
        return FaturaStyle(icon: Icons.query_builder, color: Color(0xFFFFBB00));
      case FaturaStatus.CANCELAMENTO_SOLICITADO:
        return FaturaStyle(icon: Icons.remove_circle, color: Color(0xFF77869E));
      case FaturaStatus.CANCELADO:
        return FaturaStyle(icon: Icons.remove_circle, color: Color(0xFF39404A));
      case FaturaStatus.ERROR_FATURAMENTO:
      case FaturaStatus.ERROR_CANCELAMENTO:
      case FaturaStatus.ERROR:
        return FaturaStyle(icon: Icons.error, color: Color(0xFFDF5060));
      case FaturaStatus.TODOS:
      case FaturaStatus.NAO_FATURADO:
      default:
        return FaturaStyle(icon: Icons.query_builder, color: Colors.black12);
    }
  }

  Fatura.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    assinante = json['assinante'];
    empresa =
        json['empresa'] != null ? new Empresa.fromJson(json['empresa']) : null;
    cliente =
        json['cliente'] != null ? new Cliente.fromJson(json['cliente']) : null;
    status = json['status'];
    descricao = json['descricao'];
    valorServicos = json['valor_servicos'];
    itemListaServico = json['item_lista_servico'];
    codigoTributarioMunicipio = json['codigo_tributario_municipio'];
    codigoCnae = json['codigo_cnae'];
    formaRecebimento = json['forma_recebimento'] != null
        ? new FormaRecebimento.fromJson(json['forma_recebimento'])
        : null;
    meioPagamento = json['meio_pagamento'] != null
        ? new MeioPagamento.fromJson(json['meio_pagamento'])
        : null;
    dataEmissao = json['data_emissao'];
    dataVencimento = json['data_vencimento'];
    dataPagamento = json['data_pagamento'];
    observacoes = json['observacoes'];
    motivo = json['motivo'];
    efetiva = json['efetiva'];
    servicosCount = json['servicos_count'];
    formaRecebimentoId = json['forma_recebimento_id'];
    empresaId = json['empresa_id'];
    clienteId = json['cliente_id'];
    meioPagamentoId = json['meio_pagamento_id'];
    if (json['servicos'] != null) {
      servicos = new List<Servico>();
      json['servicos'].forEach((v) {
        servicos.add(new Servico.fromJson(v));
      });
    }

    notaFiscal = json['nota_fiscal'] != null
        ? new NotaFiscal.fromJson(json['nota_fiscal'])
        : null;

    urlDownloadInvoice = json['url_download_invoice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['assinante'] = this.assinante;
    if (this.empresa != null) {
      data['empresa'] = this.empresa.toJson();
    }
    if (this.cliente != null) {
      data['cliente'] = this.cliente.toJson();
    }
    data['status'] = this.status;
    data['descricao'] = this.descricao;
    data['valor_servicos'] = this.valorServicos;
    data['item_lista_servico'] = this.itemListaServico;
    data['codigo_tributario_municipio'] = this.codigoTributarioMunicipio;
    data['codigo_cnae'] = this.codigoCnae;
    if (this.formaRecebimento != null) {
      data['forma_recebimento'] = this.formaRecebimento.toJson();
    }
    if (this.meioPagamento != null) {
      data['meio_pagamento'] = this.meioPagamento.toJson();
    }
    data['data_emissao'] = this.dataEmissao;
    data['data_vencimento'] = this.dataVencimento;
    data['data_pagamento'] = this.dataPagamento;
    data['observacoes'] = this.observacoes;
    data['motivo'] = this.motivo;
    data['efetiva'] = this.efetiva;
    data['servicos_count'] = this.servicosCount;
    data['forma_recebimento_id'] = this.formaRecebimentoId;
    data['empresa_id'] = this.empresaId;
    data['cliente_id'] = this.clienteId;
    data['meio_pagamento_id'] = this.meioPagamentoId;
    if (this.servicos != null) {
      data['servicos'] = this.servicos.map((v) => v.toJson()).toList();
    }
    if (this.notaFiscal != null) {
      data['nota_fiscal'] = this.notaFiscal.toJson();
    }
    data['url_download_invoice'] = this.urlDownloadInvoice;
    return data;
  }
}

class FaturasPorMes {
  String mes;
  int total;
  double valor;

  FaturasPorMes({this.mes, this.total, this.valor});

  FaturasPorMes.fromJson(Map<String, dynamic> json) {
    mes = json['mes'];
    total = json['total'];
    valor = json['valor'];
  }

  DateTime get date {
    return DateTime.parse(mes);
  }

  DateTime get firstDayOfMonth {
    return date;
  }

  DateTime get lastDayOfMonth {
    return new DateTime(firstDayOfMonth.year, firstDayOfMonth.month + 1, 0);
  }

  String _formatDate(DateTime dateTime) {
    return DateFormat("yyyy-MM-dd").format(dateTime).toString();
  }

  String get firstDayOfMonthFormatted {
    return _formatDate(firstDayOfMonth);
  }

  String get lastDayOfMonthFormatted {
    return _formatDate(lastDayOfMonth);
  }

  String get formattedMonth {
    return DateFormatUtils.yMMMM(mes);
  }

  String get formattedMonthAbbr {
    return DateFormatUtils.monthAbbr(mes);
  }

  String get formattedTotal {
    return "$total notas cadastradas";
  }

  String get formattedValor {
    return CurrencyFormat.money(valor);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mes'] = this.mes;
    data['total'] = this.total;
    data['valor'] = this.valor;
    return data;
  }
}
