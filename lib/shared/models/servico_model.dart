import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:intl/intl.dart';

enum ServicoStatus { TODOS, FATURADO, NAO_FATURADO, PREVISTO, NAO_PRESTADO}

class Servico extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String descricao;
  String observacoes;
  String data;
  bool isFaturado;
  bool selected = false;
  Empresa empresa;
  Cliente cliente;
  Tipo tipo;
  Subtipo subtipo;
  String paciente;
  String empresaId;
  String clienteId;
  String tipoId;
  String subtipoId;
  String cor;
  double valorServico;
  String status;
  String nomeCliente;
  bool previsto;

  Servico(
      {this.id,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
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
      this.selected});

  String get dataFormatada {
    return DateFormatUtils.yMMMMd(data);
  }

  Servico.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    cor = json['cor_referencia'];
    previsto = json['previsto'];
    status = json['status_fatura'];
    valorServico = json['valor'] != null ? double.parse(json['valor'].toString()) : 0.0;
    observacoes = json['observacoes'];
    data = json['data'];
    paciente = json['nome_paciente'];
    isFaturado = json['is_faturado'] == 1 ? true : false;
    empresa = json['empresa'] != null ? Empresa.fromJson(json['empresa']) : null;
    cliente = json['cliente'] != null ? Cliente.fromJson(json['cliente']) : null;
    tipo = json['tipo'] != null ? Tipo.fromJson(json['tipo']) : null;
    subtipo = json['subtipo'] != null ? Subtipo.fromJson(json['subtipo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['previsto'] = previsto;
    data['descricao'] = descricao;
    data['status_fatura'] = status;
    data['observacoes'] = observacoes;
    data['data'] = this.data;
    data['is_faturado'] = isFaturado;
    data['cor_referencia'] = cor;
    data['valor'] = valorServico;
    data['nome_paciente'] = paciente;

    if (cliente != null) {
      data['id_cliente'] = cliente.id;
      data['cliente_id'] = cliente.id;

    }
    if (tipo != null) {
      data['id_tipo'] = tipo.id;
      data['tipo_id'] = tipo.id;

    }
    if (subtipo != null) {
      data['id_subtipo'] = subtipo.id;
      data['subtipo_id'] = subtipo.id;

    }
    if (empresa != null) {
      data['id_empresa'] = empresa.id;
      data['empresa_id'] = empresa.id;

    }
    data.removeWhere((key, value) => value == null);
    return data;
  }
}

class ServicosPorMes {
  String year;
  String month;
  int total;

  ServicosPorMes({this.month, this.total});

  ServicosPorMes.fromJson(Map<String, dynamic> json) {
    year = json['ano'].toString();
    month = json['mes'].toString().padLeft(2, '0');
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
    return DateFormat("yyyy-MM-dd").format(dateTime).toString();
  }

  String get firstDayOfMonthFormatted {
    return _formatDate(firstDayOfMonth);
  }

  String get lastDayOfMonthFormatted {
    return _formatDate(lastDayOfMonth);
  }

  String get formattedMonth {
    return DateFormatUtils.yMMMM('$year-$month-01');
  }

  String get formattedMonthAbbr {
    return DateFormatUtils.monthAbbr('$year-$month-01');
  }

  String get formattedTotal {
    return "$total serviços cadastrados";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['month'] = month;
    data['total'] = total;
    return data;
  }
}
