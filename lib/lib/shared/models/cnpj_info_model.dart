import 'package:caveo/shared/models/model.dart';

class Atividade {
  String text;
  String code;

  Atividade({this.text, this.code});

  Atividade.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['text'] = this.text;
    data['code'] = this.code;
    return data;
  }
}

class CNPJInfo extends Model {
  Atividade atividadePrincipal;
  String dataSituacao;
  String complemento;
  String tipo;
  String nome;
  String telefone;
  String email;
  List<Atividade> atividadesSecundarias;
  String situacao;
  String bairro;
  String logradouro;
  String numero;
  String cep;
  String municipio;
  String fantasia;
  String porte;
  String abertura;
  String naturezaJuridica;
  String uf;
  String cnpj;
  String ultimaAtualizacao;
  String status;
  String efr;
  String motivoSituacao;
  String situacaoEspecial;
  String dataSituacaoEspecial;
  String capitalSocial;

  bool get isAtivo {
    return situacao == "ATIVA";
  }

  bool get isMatriz {
    return tipo == "MATRIZ";
  }

  CNPJInfo(
      {this.atividadePrincipal,
      this.dataSituacao,
      this.complemento,
      this.tipo,
      this.nome,
      this.telefone,
      this.email,
      this.atividadesSecundarias,
      this.situacao,
      this.bairro,
      this.logradouro,
      this.numero,
      this.cep,
      this.municipio,
      this.fantasia,
      this.porte,
      this.abertura,
      this.naturezaJuridica,
      this.uf,
      this.cnpj,
      this.ultimaAtualizacao,
      this.status,
      this.efr,
      this.motivoSituacao,
      this.situacaoEspecial,
      this.dataSituacaoEspecial,
      this.capitalSocial});

  CNPJInfo.fromJson(Map<String, dynamic> json) {
    print('--- JSON:' + json.toString());
    if (json['atividade_principal'] != null && json['atividade_principal'].length > 0) {
      atividadePrincipal = new Atividade.fromJson(json['atividade_principal'][0]);
    }
    dataSituacao = json['data_situacao'];
    complemento = json['complemento'];
    tipo = json['tipo'];
    nome = json['nome'];
    telefone = json['telefone'];
    email = json['email'];
    if (json['atividades_secundarias'] != null) {
      atividadesSecundarias = <Atividade>[];
      json['atividades_secundarias'].forEach((v) {
        atividadesSecundarias.add(new Atividade.fromJson(v));
      });
    }
    situacao = json['situacao'];
    bairro = json['bairro'];
    logradouro = json['logradouro'];
    numero = json['numero'];
    cep = json['cep'];
    municipio = json['municipio'];
    fantasia = json['fantasia'];
    porte = json['porte'];
    abertura = json['abertura'];
    naturezaJuridica = json['natureza_juridica'];
    uf = json['uf'];
    cnpj = json['cnpj'];
    ultimaAtualizacao = json['ultima_atualizacao'];
    status = json['status'];
    efr = json['efr'];
    motivoSituacao = json['motivo_situacao'];
    situacaoEspecial = json['situacao_especial'];
    dataSituacaoEspecial = json['data_situacao_especial'];
    capitalSocial = json['capital_social'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.atividadePrincipal != null) {
      data['atividade_principal'] = this.atividadePrincipal.toJson();
    }
    data['data_situacao'] = this.dataSituacao;
    data['complemento'] = this.complemento;
    data['tipo'] = this.tipo;
    data['nome'] = this.nome;
    data['telefone'] = this.telefone;
    data['email'] = this.email;
    if (this.atividadesSecundarias != null) {
      data['atividades_secundarias'] = this.atividadesSecundarias.map((v) => v.toJson()).toList();
    }
    data['situacao'] = this.situacao;
    data['bairro'] = this.bairro;
    data['logradouro'] = this.logradouro;
    data['numero'] = this.numero;
    data['cep'] = this.cep;
    data['municipio'] = this.municipio;
    data['fantasia'] = this.fantasia;
    data['porte'] = this.porte;
    data['abertura'] = this.abertura;
    data['natureza_juridica'] = this.naturezaJuridica;
    data['uf'] = this.uf;
    data['cnpj'] = this.cnpj;
    data['ultima_atualizacao'] = this.ultimaAtualizacao;
    data['status'] = this.status;
    data['efr'] = this.efr;
    data['motivo_situacao'] = this.motivoSituacao;
    data['situacao_especial'] = this.situacaoEspecial;
    data['data_situacao_especial'] = this.dataSituacaoEspecial;
    data['capital_social'] = this.capitalSocial;

    return data;
  }

  @override
  String toString() {
    return ''' CNPJInfo(atividadePrincipal: $atividadePrincipal, dataSituacao: $dataSituacao, 
    complemento: $complemento, tipo: $tipo, nome: $nome, telefone: $telefone, email: $email, atividadesSecundarias: $atividadesSecundarias, 
    situacao: $situacao, bairro: $bairro, logradouro: $logradouro, numero: $numero, cep: $cep, municipio: $municipio, fantasia: $fantasia, 
    porte: $porte, abertura: $abertura, naturezaJuridica: $naturezaJuridica, uf: $uf, cnpj: $cnpj, ultimaAtualizacao: $ultimaAtualizacao, 
    status: $status, efr: $efr, motivoSituacao: $motivoSituacao, situacaoEspecial: $situacaoEspecial, dataSituacaoEspecial: $dataSituacaoEspecial, 
    capitalSocial: $capitalSocial)
    ''';
  }
}
