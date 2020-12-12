import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';

class Cliente extends Model {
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
  String financeiroNome;
  String financeiroEmail;
  String financeiroTelefone;
  // Empresa clienteEmpresa;
  String clienteEmpresa;

  Cliente(
      {this.id,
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
      this.financeiroNome,
      this.financeiroEmail,
      this.financeiroTelefone,
      this.clienteEmpresa});

  Cliente.fromJson(Map<String, dynamic> json) {
    id = json['id'];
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
    financeiroNome = json['financeiro_nome'];
    financeiroEmail = json['financeiro_email'];
    financeiroTelefone = json['financeiro_telefone'];
    clienteEmpresa = json['cliente_empresa'];
    // clienteEmpresa = json['cliente_empresa'] != null
    //     ? new Empresa.fromJson((json['cliente_empresa']))
    //     : null;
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
    data['financeiro_nome'] = this.financeiroNome;
    data['financeiro_email'] = this.financeiroEmail;
    data['financeiro_telefone'] = this.financeiroTelefone;
    data['cliente_empresa'] = this.clienteEmpresa;
    // if (this.clienteEmpresa != null) {
    //   data['cliente_empresa'] = this.clienteEmpresa.toJson();
    // }
    return data;
  }
}
