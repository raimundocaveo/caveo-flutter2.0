import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/models/tipo_model.dart';

class Servico extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String descricao;
  String observacoes;
  String data;
  bool isFaturado;
  Empresa empresa;
  Cliente cliente;
  Tipo tipo;
  Subtipo subtipo;
  String paciente;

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
      this.paciente});

  Servico.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    observacoes = json['observacoes'];
    data = json['data'];
    paciente = json['nome_paciente'];
    isFaturado = json['is_faturado'];
    empresa =
        json['empresa'] != null ? new Empresa.fromJson(json['empresa']) : null;
    cliente =
        json['cliente'] != null ? new Cliente.fromJson(json['cliente']) : null;
    tipo = json['tipo'] != null ? new Tipo.fromJson(json['tipo']) : null;
    subtipo =
        json['subtipo'] != null ? new Subtipo.fromJson(json['subtipo']) : null;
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
    if (this.empresa != null) {
      data['empresa'] = this.empresa.toJson();
    }
    if (this.cliente != null) {
      data['cliente'] = this.cliente.toJson();
    }
    if (this.tipo != null) {
      data['tipo'] = this.tipo.toJson();
    }
    if (this.subtipo != null) {
      data['subtipo'] = this.subtipo.toJson();
    }
    data.removeWhere((key, value) => value == null);
    return data;
  }
}
