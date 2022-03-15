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
    return tipoPessoa == 'JURIDICA' ? 'Pessoa Júridica' : 'Pessoa Física';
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
    data['id'] = id;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['tipo_pessoa'] = tipoPessoa;
    data['nome'] = nome;
    data['fantasia'] = fantasia;
    data['numero_documento'] = numeroDocumento;
    data['inscricao_municipal'] = inscricaoMunicipal;
    data['inscricao_estadual'] = inscricaoEstadual;
    data['email'] = email;
    data['telefone'] = telefone;
    data['celular'] = celular;
    data['cep'] = cep;
    data['uf'] = uf;
    data['logradouro'] = logradouro;
    data['numero'] = numero;
    data['bairro'] = bairro;
    data['complemento'] = complemento;
    data['municipio'] = municipio;
    data['municipio_codigo_ibge'] = municipioCodigoIbge;
    data['external_id'] = externalId;
    data['financeiro_nome'] = financeiroNome;
    data['financeiro_email'] = financeiroEmail;
    data['financeiro_telefone'] = financeiroTelefone;
    data['cliente_empresa'] = clienteEmpresa;
    // if (this.clienteEmpresa != null) {
    //   data['cliente_empresa'] = this.clienteEmpresa.toJson();
    // }
    return data;
  }

  void importCNPJResult(CNPJInfo info) {
    nome = info.nome;
    fantasia = info.fantasia;
  }

  void importCEPResult(CEPInfo info) {
    municipioCodigoIbge = info.codigoIbge;
    bairro = info.bairro ?? 'Ausente';
    municipio = info.nomeLocalidade ?? 'Ausente';
    logradouro = info.nomeLogradouro ?? 'Ausente';
    uf = info.uf ?? 'Ausente';
    cep = info.cep ?? 'Ausente';
  }

  String endereco() {
    final linhas = [
      logradouro ?? 'Ausente',
      numero ?? 'Ausente',
      bairro ?? 'Ausente',
      municipio ?? 'Ausente',
    ];

    return linhas.join(', ');
  }
}
