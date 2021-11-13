import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:caveo/shared/models/pessoa_model.dart';

class Cliente extends Pessoa {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String tipoPessoa;
  String financeiroNome;
  String financeiroEmail;
  String financeiroTelefone;
  String clienteEmpresa;

  Cliente();

  String get tipoPessoaDescricao {
    return this.tipoPessoa == "JURIDICA" ? "Pessoa Júridica" : "Pessoa Física";
  }

  Cliente.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    tipoPessoa = json['tipo_pessoa'];
    nome = json['nome'] ?? '';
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
    externalId = json['external_id'].toString();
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

  void importCNPJResult(CNPJInfo info) {
    this.nome = info.nome;
    this.fantasia = info.fantasia;
  }

  void importCEPResult(CEPInfo info) {
    this.municipioCodigoIbge = info.codigoIbge;
    this.bairro = info.bairro;
    this.municipio = info.nomeLocalidade;
    this.logradouro = info.nomeLogradouro;
    this.uf = info.uf;
    this.cep = info.cep;
  }

  String endereco() {
    final linhas = [
      this.logradouro ?? "",
      this.numero ?? "",
      this.bairro ?? "",
      this.municipio ?? "",
    ];

    return linhas.join(", ");
  }
}
