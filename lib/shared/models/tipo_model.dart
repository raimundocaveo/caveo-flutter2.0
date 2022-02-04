import 'package:caveo/shared/models/model.dart';

class Tipo extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String descricao;
  String codigoCnae;
  String codigoItemListaServico;
  String tipoPessoa;
  String descricaoSubtipo;
  String sugestaoObservacao;
  bool exibirCampoDescricao;
  bool isAtivo;
  bool temSubtipo;

  Tipo(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.descricao,
      this.codigoCnae,
      this.codigoItemListaServico,
      this.tipoPessoa,
      this.descricaoSubtipo,
      this.sugestaoObservacao,
      this.exibirCampoDescricao,
      this.isAtivo,
      this.temSubtipo});

  Tipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    codigoCnae = json['codigo_cnae'];
    codigoItemListaServico = json['codigo_item_lista_servico'];
    tipoPessoa = json['tipo_pessoa'];
    descricaoSubtipo = json['descricao_subtipo'];
    sugestaoObservacao = json['sugestao_observacao'];
    exibirCampoDescricao = json['exibir_campo_descricao'];
    isAtivo = json['is_ativo'] == 1 ? true : false;
    // temSubtipo = json['tem_subtipo'];
    temSubtipo = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['descricao'] = this.descricao;
    data['codigo_cnae'] = this.codigoCnae;
    data['codigo_item_lista_servico'] = this.codigoItemListaServico;
    data['tipo_pessoa'] = this.tipoPessoa;
    data['descricao_subtipo'] = this.descricaoSubtipo;
    data['sugestao_observacao'] = this.sugestaoObservacao;
    data['exibir_campo_descricao'] = this.exibirCampoDescricao;
    data['is_ativo'] = this.isAtivo;
    data['tem_subtipo'] = this.temSubtipo;
    return data;
  }
}
