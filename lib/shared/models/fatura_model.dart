import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../utils/currency_format.dart';
import '../utils/date_format_utils.dart';
import 'cliente_model.dart';
import 'empresa_model.dart';
import 'forma_recebimento.dart';
import 'meio_pagamento.dart';
import 'model.dart';
import 'servico_model.dart';

enum FaturaStatus {
  TODOS,
  FATURADO,
  NAO_FATURADO,
  FATURAMENTO_SOLICITADO,
  ERRO_FATURAMENTO,
  CANCELAMENTO_SOLICITADO,
  ERRO_CANCELAMENTO,
  CANCELADO,
  ERRO
}

class FaturaStyle {
  final String? statusLabel;
  final String? statusStage;
  final IconData icon;
  final Color color;

  FaturaStyle({
    this.statusLabel,
    this.statusStage,
    required this.icon,
    required this.color,
  });
}

class Fatura extends Model {
  String? status;
  double? total;
  Cliente? client;
  String? cnaeCode;
  String? createdAt;
  String? updatedAt;
  Empresa? enterprise;
  String? description;
  FormaRecebimento? formaRecebimento;
  MeioPagamento? meioPagamento;
  String? issueDate;
  String? payday;
  String? observation;
  String? cancellationReason;
  bool? efetiva;
  int? servicosCount;
  String? formaRecebimentoId;
  String? enterpriseId;
  String? clientId;
  String? meioPagamentoId;
  List<Servico>? servicos;
  String? xmlFile;
  String? pdfFile;
  String? expectedDate;

  Fatura();

  String get dataEmissaoFormatada {
    return DateFormatUtils.yMMMMd(issueDate!)!;
  }

  String get valorServicosFormatado {
    return CurrencyFormat.money(total)!;
  }

  String get formattedCountServicos {
    return '${servicos!.length} serviços';
  }

  bool get isFaturado {
    return statusEnum == FaturaStatus.FATURADO;
  }

  bool get isCancelado {
    return statusEnum == FaturaStatus.CANCELADO;
  }

  bool get isSolicitado {
    return statusEnum == FaturaStatus.FATURAMENTO_SOLICITADO;
  }

  int get servicosLength {
    return servicosCount ?? (servicos != null ? servicos!.length : 0);
  }

  bool get isPendente {
    return [
      FaturaStatus.FATURAMENTO_SOLICITADO,
      FaturaStatus.CANCELAMENTO_SOLICITADO,
    ].contains(statusEnum);
  }

  bool get isError {
    return [
      FaturaStatus.ERRO_CANCELAMENTO,
      FaturaStatus.ERRO,
    ].contains(statusEnum);
  }

  String get mensagemError {
    return 'mensagemError';
  }

  FaturaStatus get statusEnum {
    switch (status) {
      case 'FATURADO':
        return FaturaStatus.FATURADO;
      case 'NAO_FATURADO':
        return FaturaStatus.NAO_FATURADO;
      case 'FATURAMENTO_SOLICITADO':
        return FaturaStatus.FATURAMENTO_SOLICITADO;
      case 'CANCELAMENTO_SOLICITADO':
        return FaturaStatus.CANCELAMENTO_SOLICITADO;
      case 'ERROR_FATURAMENTO':
        return FaturaStatus.ERRO_FATURAMENTO;
      case 'ERROR_CANCELAMENTO':
        return FaturaStatus.ERRO_CANCELAMENTO;
      case 'CANCELADO':
        return FaturaStatus.CANCELADO;
      case 'ERROR':
        return FaturaStatus.ERRO;
      default:
        return FaturaStatus.NAO_FATURADO;
    }
  }

  String get statusLabel {
    switch (status) {
      case 'FATURADO':
        return 'Faturado';
      case 'NAO_FATURADO':
        return 'Não faturado';
      case 'FATURAMENTO_SOLICITADO':
        return 'Faturamento solicitado';
      case 'CANCELAMENTO_SOLICITADO':
        return 'Cancelamento solicitado';
      case 'ERRO_FATURAMENTO':
        return 'Erro no faturamento';
      case 'ERRO_CANCELAMENTO':
        return 'Erro no cancelamento';
      case 'CANCELADO':
        return 'Cancelado';
      case 'ERRO':
        return 'Error';
      default:
        return 'Não definido';
    }
  }

  FaturaStyle get style {
    switch (statusEnum) {
      case FaturaStatus.FATURADO:
        return FaturaStyle(icon: Icons.check_circle, color: const Color(0xFF12C869));
      case FaturaStatus.FATURAMENTO_SOLICITADO:
        return FaturaStyle(icon: Icons.query_builder_sharp, color: const Color(0xFFFFBB00));
      case FaturaStatus.CANCELAMENTO_SOLICITADO:
        return FaturaStyle(icon: Icons.remove_circle, color: const Color(0xFF77869E));
      case FaturaStatus.CANCELADO:
        return FaturaStyle(icon: Icons.remove_circle, color: const Color(0xFF39404A));
      case FaturaStatus.ERRO_FATURAMENTO:
      case FaturaStatus.ERRO_CANCELAMENTO:
      case FaturaStatus.ERRO:
        return FaturaStyle(icon: Icons.error, color: const Color(0xFFDF5060));
      case FaturaStatus.TODOS:
      case FaturaStatus.NAO_FATURADO:
      default:
        return FaturaStyle(icon: Icons.query_builder, color: Colors.black12);
    }
  }

  Fatura.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    enterprise = json['enterprise'] != null ? Empresa.fromJson(json['enterprise']) : null;
    client = json['client'] != null ? Cliente.fromJson(json['client']) : null;
    status = json['status'];
    description = json['description'];
    total = double.tryParse(json['total'].toString())!;
    cnaeCode = json['cnaeCode'];
    xmlFile = json['xmlFile'];
    pdfFile = json['pdfFile'];
    issueDate = json['issueDate'];
    payday = json['payday'];
    observation = json['observation'];
    clientId = json['clientId'].toString();
    enterpriseId = json['enterpriseId'].toString();
    cancellationReason = json['cancellationReason'];
    expectedDate = json['expectedDate'];

    // TODO(Tiburcio): Remover apos confirmação de que não será realmente utilizado
    // servicosCount = json['servicos_count'];
    // meioPagamentoId = json['id_meio_pagamento'].toString();
    // formaRecebimentoId = json['id_forma_recebimento'].toString();
    // meioPagamento = json['meio_pagamento'] != null ? MeioPagamento.fromJson(json['meio_pagamento']) : null;
    // formaRecebimento = json['forma_recebimento'] != null ? FormaRecebimento.fromJson(json['forma_recebimento'])

    if (json['services'] != null) {
      servicos = <Servico>[];
      json['services'].forEach((v) {
        v.addAll({'client': json['client'], 'enterprise': json['enterprise']});
        servicos!.add(Servico.fromJson(v));
      });
    }
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['status'] = status;
    data['description'] = description;
    data['total'] = total;
    data['cnaeCode'] = cnaeCode;
    data['issueDate'] = issueDate;
    data['payday'] = payday;
    data['observation'] = observation;
    data['cancellationReason'] = cancellationReason;
    data['pdfFile'] = pdfFile;
    data['xmlFile'] = xmlFile;
    data['expectedDate'] = expectedDate;
    data['servicesIds'] = servicos!.map((v) => v.id).toList();

    if (enterprise != null) {
      data['enterpriseId'] = enterprise!.id;
    } else {
      data['enterpriseId'] = enterpriseId;
    }

    if (client != null) {
      data['clientId'] = client!.id;
    } else {
      data['clientId'] = clientId;
    }

    return data;
  }
}

class FaturasPorMes extends Model {
  String? mes;
  String? ano;
  int? total;
  double? valor;
  int? qtdeServicoFaturado;
  int? qtdeServicoNaoFaturado;

  static double checkDouble(dynamic value) {
    if (value is String) {
      return double.parse(value);
    } else {
      return value;
    }
  }

  FaturasPorMes({
    this.mes,
    this.ano,
    this.total,
    this.valor,
    required this.qtdeServicoFaturado,
    required this.qtdeServicoNaoFaturado,
  });

  FaturasPorMes.fromJson(Map<String, dynamic> json) {
    mes = json['mes'].toString().padLeft(2, '0');
    ano = json['ano'].toString();
    total = int.parse(json['total'].toString());
    valor = double.parse(json['valor'].toString());

    qtdeServicoFaturado =
        json['qtde_servico_faturado'] != null ? int.parse(json['qtde_servico_faturado'].toString()) : 0;
    qtdeServicoNaoFaturado =
        json['qtde_servico_nao_faturado'] != null ? int.parse(json['qtde_servico_nao_faturado'].toString()) : 0;
  }

  DateTime get date {
    return DateTime.parse('$ano-$mes-01');
  }

  DateTime get firstDayOfMonth {
    return date;
  }

  DateTime get lastDayOfMonth {
    return DateTime(firstDayOfMonth.year, firstDayOfMonth.month + 1, 0);
  }

  String _formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime).toString();
  }

  String get firstDayOfMonthFormatted {
    return _formatDate(firstDayOfMonth);
  }

  String get lastDayOfMonthFormatted {
    return _formatDate(lastDayOfMonth);
  }

  String get formattedMonth {
    return DateFormatUtils.yMMMM('$ano-$mes-01')!;
  }

  String get formattedMonthAbbr {
    return DateFormatUtils.monthAbbr('$ano-$mes-01')!;
  }

  String get formattedTotal {
    return '$total notas cadastradas';
  }

  String get formattedValor {
    return CurrencyFormat.money(valor)!;
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['mes'] = mes;
    data['total'] = total;
    data['valor'] = valor;
    return data;
  }
}
