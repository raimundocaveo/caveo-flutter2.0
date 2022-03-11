import 'package:caveo/shared/models/model.dart';

class CEPInfo extends Model {
  String cep;
  String tipo;
  String nome;
  String uf;
  String nomeLocalidade;
  String codigoIbge;
  String tipoLogradouro;
  String nomeLogradouro;
  String bairro;
  String descricao;

  CEPInfo(
      {this.cep,
      this.tipo,
      this.nome,
      this.uf,
      this.nomeLocalidade,
      this.codigoIbge,
      this.tipoLogradouro,
      this.nomeLogradouro,
      this.bairro,
      this.descricao});

  CEPInfo.fromJson(Map<String, dynamic> json) {
    cep = json['cep'];
    tipo = json['tipo'];
    nome = json['nome'];
    uf = json['uf'];
    nomeLocalidade = json['nome_localidade'];
    codigoIbge = json['codigo_ibge'];
    tipoLogradouro = json['tipo_logradouro'];
    nomeLogradouro = json['nome_logradouro'];
    bairro = json['bairro'];
    descricao = json['descricao'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cep'] = this.cep;
    data['tipo'] = this.tipo;
    data['nome'] = this.nome;
    data['uf'] = this.uf;
    data['nome_localidade'] = this.nomeLocalidade;
    data['codigo_ibge'] = this.codigoIbge;
    data['tipo_logradouro'] = this.tipoLogradouro;
    data['nome_logradouro'] = this.nomeLogradouro;
    data['bairro'] = this.bairro;
    data['descricao'] = this.descricao;
    return data;
  }

  String toReadableAddress() {
    return "$cep - ${[
      '${tipoLogradouro ?? 'Ausente'} ${nomeLogradouro ?? 'Ausente'}',
      bairro ?? 'Ausente',
      nomeLocalidade ?? 'Ausente',
      uf ?? 'Ausente',
    ].join(", ")}" ?? 'Ausente';
  }
}
