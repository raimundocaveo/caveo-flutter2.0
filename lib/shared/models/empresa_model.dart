import 'package:caveo/shared/models/model.dart';

class Empresa extends Model {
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
  String naturezaOperacao;
  String regimeEspecialTributacao;
  bool isMatriz;
  bool isSimplesNacional;
  bool isIncentivadorCultural;
  bool isIssRetido;
  String certificadoArquivo;
  String certificadoSenha;
  String arquivoContratoLocacao;
  String arquivoContratoSocial;
  String focusnfeTokenHomologacao;
  String focusnfeTokenProducao;
  String focusnfeHookId;

  Empresa(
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
      this.naturezaOperacao,
      this.regimeEspecialTributacao,
      this.isMatriz,
      this.isSimplesNacional,
      this.isIncentivadorCultural,
      this.isIssRetido,
      this.certificadoArquivo,
      this.certificadoSenha,
      this.arquivoContratoLocacao,
      this.arquivoContratoSocial,
      this.focusnfeTokenHomologacao,
      this.focusnfeTokenProducao,
      this.focusnfeHookId});

  Empresa.fromJson(Map<String, dynamic> json) {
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
    naturezaOperacao = json['natureza_operacao'];
    regimeEspecialTributacao = json['regime_especial_tributacao'];
    isMatriz = json['is_matriz'];
    isSimplesNacional = json['is_simples_nacional'];
    isIncentivadorCultural = json['is_incentivador_cultural'];
    isIssRetido = json['is_iss_retido'];
    certificadoArquivo = json['certificado_arquivo'];
    certificadoSenha = json['certificado_senha'];
    arquivoContratoLocacao = json['arquivo_contrato_locacao'];
    arquivoContratoSocial = json['arquivo_contrato_social'];
    focusnfeTokenHomologacao = json['focusnfe_token_homologacao'];
    focusnfeTokenProducao = json['focusnfe_token_producao'];
    focusnfeHookId = json['focusnfe_hook_id'];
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
    data['natureza_operacao'] = this.naturezaOperacao;
    data['regime_especial_tributacao'] = this.regimeEspecialTributacao;
    data['is_matriz'] = this.isMatriz;
    data['is_simples_nacional'] = this.isSimplesNacional;
    data['is_incentivador_cultural'] = this.isIncentivadorCultural;
    data['is_iss_retido'] = this.isIssRetido;
    data['certificado_arquivo'] = this.certificadoArquivo;
    data['certificado_senha'] = this.certificadoSenha;
    data['arquivo_contrato_locacao'] = this.arquivoContratoLocacao;
    data['arquivo_contrato_social'] = this.arquivoContratoSocial;
    data['focusnfe_token_homologacao'] = this.focusnfeTokenHomologacao;
    data['focusnfe_token_producao'] = this.focusnfeTokenProducao;
    data['focusnfe_hook_id'] = this.focusnfeHookId;
    return data;
  }
}
