import 'empresa_model.dart';
import 'forma_recebimento.dart';
import 'model.dart';

class MeioPagamento extends Model {
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? nome;
  String? agencia;
  String? conta;
  String? observacoes;
  Empresa? empresa;
  String? empresaId;
  FormaRecebimento? formaRecebimento;
  String? formaRecebimentoId;

  MeioPagamento({
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.nome,
    this.agencia,
    this.conta,
    this.observacoes,
    this.empresa,
    this.empresaId,
    this.formaRecebimento,
    this.formaRecebimentoId,
  });

  String get dadosBancarios {
    final values = <String>[];

    values.add(agencia!);
    values.add(conta!);

    return values.join(' / ');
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
    empresa = json['empresa'] != null ? Empresa.fromJson(json['empresa']) : null;
    empresaId = json['empresa_id'];
    formaRecebimento = json['forma_recebimento'] != null ? FormaRecebimento.fromJson(json['forma_recebimento']) : null;
    formaRecebimentoId = json['id_forma_recebimento'].toString();
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['nome'] = nome;
    data['agencia'] = agencia;
    data['conta'] = conta;
    data['observacoes'] = observacoes;

    if (empresa != null) {
      data['empresa'] = empresa!.toJson();
      data['empresa_id'] = empresa!.id;
    } else {
      data['empresa_id'] = empresaId;
    }

    if (formaRecebimento != null) {
      data['forma_recebimento'] = formaRecebimento!.toJson();
      data['forma_recebimento_id'] = formaRecebimento!.id;
    } else {
      data['forma_recebimento_id'] = formaRecebimentoId;
    }

    return data;
  }
}
