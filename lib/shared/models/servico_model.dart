import 'package:intl/intl.dart';

import '../../models/client.dart';
import '../utils/date_format_utils.dart';
import 'empresa_model.dart';
import 'model.dart';
import 'subtipo_model.dart';
import 'tipo_model.dart';

enum ServicoStatus {
  TODOS,
  FATURADO,
  NAO_FATURADO,
  PREVISTO,
  NAO_PRESTADO;

  @override
  String toString() {
    switch (this) {
      case FATURADO:
        return 'FATURADO';
      case NAO_FATURADO:
        return 'NAO_FATURADO';
      case PREVISTO:
        return 'PREVISTO';
      case NAO_PRESTADO:
        return 'NAO_PRESTADO';
      default:
        return 'TODOS';
    }
  }
}

class Servico extends Model {
  String? createdAt;
  String? updatedAt;
  String? descricao;
  String? observacoes;
  String? data;
  bool? isFaturado;
  bool? selected = false;
  Empresa? empresa;
  Client? cliente;
  Tipo? tipo;
  Subtipo? subtipo;
  String? paciente;
  String? empresaId;
  String? clienteId;
  String? tipoId;
  String? subtipoId;
  String? cor;
  double? valorServico;
  String? status;
  String? nomeCliente;
  bool? previsto;

  Servico({
    this.status,
    this.createdAt,
    this.updatedAt,
    this.descricao,
    this.observacoes,
    this.data,
    this.isFaturado,
    this.empresa,
    this.cliente,
    this.tipo,
    this.subtipo,
    this.paciente,
    this.cor,
    this.valorServico,
    this.selected,
  });

  String get dataFormatada {
    return DateFormatUtils.yMMMMd(data ?? '') ?? '';
  }

  static List<Servico> fromMaps(List<dynamic> result) {
    return result.map((invoiceMap) {
      return Servico.fromJson(invoiceMap);
    }).toList();
  }

  Servico.fromJson(Map<String, dynamic> json) {
    if (json['service_subtype'] != null) json['service_subtype']['type'] = json['service_type'];

    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cor = json['color'];
    status = json['status'];
    descricao = json['description'];
    data = json['date'];
    observacoes = json['observation'];
    paciente = json['patientName'];
    cliente = json['client'] != null ? Client.fromMap(json['client']) : null;
    tipo = json['service_type'] != null ? Tipo.fromJson(json['service_type']) : null;
    isFaturado = json['invoiceFinished'] == 0 ? false : true;
    valorServico = json['total'] != null ? double.parse(json['total'].toString()) : 0.0;
    empresa = json['enterprise'] != null ? Empresa.fromJson(json['enterprise']) : null;
    subtipo = json['service_subtype'] != null ? Subtipo.fromJson(json['service_subtype']) : null;
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;

    data['scheduled'] = previsto;

    data['description'] = descricao;
    data['status'] = status;
    data['observation'] = observacoes;
    data['date'] = this.data;
    data['invoiceFinished'] = isFaturado;
    data['color'] = cor;
    data['total'] = valorServico;
    data['patientName'] = paciente;

    data['serviceTypeId'] = tipo!.id;
    data['clientId'] = cliente!.id;
    data['enterpriseId'] = empresa!.id;
    data['serviceSubtypeId'] = subtipo?.id;

    data.removeWhere((key, value) => value == null);
    return data;
  }
}

class ServicosPorMes {
  String? year;
  String? month;
  int? total;

  ServicosPorMes({this.month, this.total});

  ServicosPorMes.fromJson(Map<String, dynamic> json) {
    year = json['year'].toString();
    month = json['month'].toString().padLeft(2, '0');
    total = json['total'];
  }

  DateTime get date {
    return DateTime.parse('$year-$month-01');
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
    return DateFormatUtils.yMMMM('$year-$month-01')!;
  }

  String get formattedMonthAbbr {
    return DateFormatUtils.monthAbbr('$year-$month-01')!;
  }

  String get formattedTotal {
    return '$total serviços cadastrados';
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['month'] = month;
    data['total'] = total;
    return data;
  }
}
