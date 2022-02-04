import 'package:caveo/shared/models/model.dart';

class Pessoa extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String tipoPessoa;
  String nome;
  String fantasia;
  String numeroDocumento;
  String inscricaoMunicipal;
  String inscricaoEstadual;
  String email;
  String telefone;
  String celular;
  String cep;
  String uf;
  String logradouro;
  String numero;
  String bairro;
  String complemento;
  String municipio;
  String municipioCodigoIbge;
  String externalId;

  Pessoa({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.tipoPessoa,
    this.nome,
    this.fantasia,
    this.numeroDocumento,
    this.inscricaoMunicipal,
    this.inscricaoEstadual,
    this.email,
    this.telefone,
    this.celular,
    this.cep,
    this.uf,
    this.logradouro,
    this.numero,
    this.bairro,
    this.complemento,
    this.municipio,
    this.municipioCodigoIbge,
    this.externalId,
  });

  Pessoa.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    tipoPessoa = json['tipo_pessoa'];
    nome = json['nome'];
    fantasia = json['fantasia'];
    numeroDocumento = json['numero_documento'];
    inscricaoMunicipal = json['inscricao_municipal'];
    inscricaoEstadual = json['inscricao_estadual'];
    email = json['email'];
    telefone = json['telefone'];
    celular = json['celular'];
    cep = json['cep'];
    uf = json['uf'];
    logradouro = json['logradouro'];
    numero = json['numero'];
    bairro = json['bairro'];
    complemento = json['complemento'];
    municipio = json['municipio'];
    municipioCodigoIbge = json['municipio_codigo_ibge'];
    externalId = json['external_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['tipo_pessoa'] = this.tipoPessoa;
    data['nome'] = this.nome;
    data['fantasia'] = this.fantasia;
    data['numero_documento'] = this.numeroDocumento;
    data['inscricao_municipal'] = this.inscricaoMunicipal;
    data['inscricao_estadual'] = this.inscricaoEstadual;
    data['email'] = this.email;
    data['telefone'] = this.telefone;
    data['celular'] = this.celular;
    data['cep'] = this.cep;
    data['uf'] = this.uf;
    data['logradouro'] = this.logradouro;
    data['numero'] = this.numero;
    data['bairro'] = this.bairro;
    data['complemento'] = this.complemento;
    data['municipio'] = this.municipio;
    data['municipio_codigo_ibge'] = this.municipioCodigoIbge;
    data['external_id'] = this.externalId;
    return data;
  }
}
