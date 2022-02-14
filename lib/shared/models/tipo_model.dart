import 'model.dart';

class Tipo extends Model {
  String id;
  String descricao;
  String tipoPessoa;
  String descricaoSubtipo;
  String sugestaoObservacao;
  bool exibirCampoDescricao;
  String icone;
  bool isAtivo;

  Tipo({
    this.id,
    this.descricao,
    this.descricaoSubtipo,
    this.tipoPessoa,
    this.sugestaoObservacao,
    this.exibirCampoDescricao,
    this.icone,
    this.isAtivo,
  });

  Tipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    descricao = json['descricao'];
    tipoPessoa = json['tipo_pessoa'];
    icone = json['icone'];
    descricaoSubtipo = json['descricao_subtipo'];
    sugestaoObservacao = json['sugestao_observacao'];
    exibirCampoDescricao = json['exibir_campo_descricao'] == 1 ? true : false;
    isAtivo = json['is_ativo'] == 1 ? true : false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['id'] = id;
    data['descricao'] = descricao;
    data['tipo_pessoa'] = tipoPessoa;
    data['icone'] = icone;
    data['descricao_subtipo'] = descricaoSubtipo;
    data['sugestao_observacao'] = sugestaoObservacao;
    data['exibir_campo_descricao'] = exibirCampoDescricao;
    data['is_ativo'] = isAtivo;
    return data;
  }
}
