import 'empresa_model.dart';
import 'forma_recebimento.dart';
import 'model.dart';

class MeioPagamento extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String nome;
  String agencia;
  String conta;
  String observacoes;
  Empresa empresa;
  String empresaId;
  FormaRecebimento formaRecebimento;
  String formaRecebimentoId;

  MeioPagamento(
      {this.id, this.createdAt, this.updatedAt, this.deletedAt, this.nome, this.agencia, this.conta, this.observacoes, this.empresa, this.empresaId, this.formaRecebimento, this.formaRecebimentoId});

  String get dadosBancarios {
    List<String> values = [];

    if (agencia != null) values.add(agencia);
    if (conta != null) values.add(conta);

    return values.join(" / ");
  }

  MeioPagamento.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deleted_at'];
    nome = json['nome'];
    agencia = json['agencia'];
    conta = json['conta'];
    observacoes = json['observacoes'];
    empresa = json['empresa'] != null ? new Empresa.fromJson(json['empresa']) : null;
    empresaId = json['empresa_id'];
    formaRecebimento = json['forma_recebimento'] != null ? new FormaRecebimento.fromJson(json['forma_recebimento']) : null;
    formaRecebimentoId = json['id_forma_recebimento'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.id != null) data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['nome'] = this.nome;
    data['agencia'] = this.agencia;
    data['conta'] = this.conta;
    data['observacoes'] = this.observacoes;

    if (this.empresa != null) {
      data['empresa'] = this.empresa.toJson();
      data['empresa_id'] = this.empresa.id;
    } else {
      data['empresa_id'] = this.empresaId;
    }

    if (this.formaRecebimento != null) {
      data['forma_recebimento'] = this.formaRecebimento.toJson();
      data['forma_recebimento_id'] = this.formaRecebimento.id;
    } else {
      data['forma_recebimento_id'] = this.formaRecebimentoId;
    }

    return data;
  }
}
