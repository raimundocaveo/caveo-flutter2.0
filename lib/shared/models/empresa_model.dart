import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:caveo/shared/models/pessoa_model.dart';

class Empresa extends Pessoa {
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
  String cnaePrincipal;
  String cnaeSencundario;

  Empresa.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    externalId = json['external_id'].toString();
    naturezaOperacao = json['natureza_operacao'].toString();
    regimeEspecialTributacao = json['regime_especial_tributacao'].toString();
    isMatriz = json['is_matriz'] == 1 ? true : false;
    isSimplesNacional = json['is_simples_nacional'] == 1 ? true : false;
    isIncentivadorCultural = json['is_incentivador_cultural'] == 1 ? true : false;
    isIssRetido = json['is_iss_retido'] == 1 ? true : false;
    certificadoArquivo = json['certificado_arquivo'];
    certificadoSenha = json['certificado_senha'];
    arquivoContratoLocacao = json['arquivo_contrato_locacao'];
    arquivoContratoSocial = json['arquivo_contrato_social'];
    focusnfeTokenHomologacao = json['focusnfe_token_homologacao'];
    focusnfeTokenProducao = json['focusnfe_token_producao'];
    focusnfeHookId = json['focusnfe_hook_id'];
    cnaePrincipal = json['cnae_principal'];
    cnaeSencundario = json['cnae_sencundario'];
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
    data['natureza_operacao'] = 1;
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
    data['cnae_principal'] = this.cnaePrincipal;
    data['cnae_sencundario'] = this.cnaeSencundario;
    return data;
  }

  void importCNPJResult(CNPJInfo info) {
    this.nome = info.nome;
    this.fantasia = info.fantasia;
    this.isMatriz = info.isMatriz;
    this.naturezaOperacao = info.naturezaJuridica;
    this.cnaePrincipal = info.atividadePrincipal.code;
    this.cnaeSencundario = info.atividadesSecundarias.first.code ?? null;
  }

  void importCEPResult(CEPInfo info) {
    this.municipioCodigoIbge = info.codigoIbge;
    this.bairro = info.bairro;
    this.municipio = info.nomeLocalidade;
    this.logradouro = info.nomeLogradouro;
    this.uf = info.uf;
    this.cep = info.cep;
  }

  @override
  String toString() {
    return '''Empresa(
      naturezaOperacao: $naturezaOperacao, regimeEspecialTributacao: $regimeEspecialTributacao, isMatriz: $isMatriz, isSimplesNacional: $isSimplesNacional, isIncentivadorCultural: $isIncentivadorCultural, isIssRetido: $isIssRetido, 
      certificadoArquivo: $certificadoArquivo, certificadoSenha: $certificadoSenha, arquivoContratoLocacao: $arquivoContratoLocacao, arquivoContratoSocial: $arquivoContratoSocial, focusnfeTokenHomologacao: $focusnfeTokenHomologacao, focusnfeTokenProducao: $focusnfeTokenProducao, focusnfeHookId: $focusnfeHookId, cnaePrincipal: $cnaePrincipal, cnaeSencundario: $cnaeSencundario)''';
  }
}
