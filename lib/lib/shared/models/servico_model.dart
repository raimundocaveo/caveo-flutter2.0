import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:intl/intl.dart';

enum ServicoStatus { TODOS, FATURADO, NAO_FATURADO }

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

  Servico(
      {this.id,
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
      this.selected});

  String get dataFormatada {
    return DateFormatUtils.yMMMMd(data);
  }

  Servico.fromJson(Map<String, dynamic> json) {
    // print('DADO JSON:' + json['cliente'].toString());
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    observacoes = json['observacoes'];
    data = json['data'];
    paciente = json['nome_paciente'];
    isFaturado = json['is_faturado'] == 1 ? true : false;
    empresa = json['empresa'] != null ? new Empresa.fromJson(json['empresa']) : null;
    cliente = json['cliente'] != null ? new Cliente.fromJson(json['cliente']) : null;
    tipo = json['tipo'] != null ? new Tipo.fromJson(json['tipo']) : null;
    subtipo = json['subtipo'] != null ? new Subtipo.fromJson(json['subtipo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['descricao'] = this.descricao;
    data['observacoes'] = this.observacoes;
    data['data'] = this.data;
    data['is_faturado'] = this.isFaturado;
    data['nome_paciente'] = this.paciente;
    if (this.cliente != null) {
      data['cliente_id'] = this.cliente.id;
    }
    if (this.tipo != null) {
      data['tipo_id'] = this.tipo.id;
    }
    if (this.subtipo != null) {
      data['subtipo_id'] = this.subtipo.id;
    }
    if (this.empresa != null) {
      data['empresa_id'] = this.empresa.id;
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
    month = json['mes'].toString().padLeft(2,'0');
    total = json['total'];
  }

  DateTime get date {
    // return DateTime.parse(month);
    return DateTime.parse('$year-$month-01');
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
    // return DateFormatUtils.yMMMM(month);
    return DateFormatUtils.yMMMM('$year-$month-01');
  }

  String get formattedMonthAbbr { 
    return DateFormatUtils.monthAbbr('$year-$month-01');
  }

  String get formattedTotal {
    return "$total serviços cadastrados";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['month'] = this.month;
    data['total'] = this.total;
    return data;
  }
}
