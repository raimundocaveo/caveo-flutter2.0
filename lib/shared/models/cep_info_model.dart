import 'model.dart';

class CEPInfo extends Model {
  String? cep;
  String? tipo;
  String? nome;
  String? uf;
  String? nomeLocalidade;
  String? codigoIbge;
  String? tipoLogradouro;
  String? nomeLogradouro;
  String? bairro;
  String? descricao;

  CEPInfo({
    this.cep,
    this.tipo,
    this.nome,
    this.uf,
    this.nomeLocalidade,
    this.codigoIbge,
    this.tipoLogradouro,
    this.nomeLogradouro,
    this.bairro,
    this.descricao,
  });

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

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['cep'] = cep;
    data['tipo'] = tipo;
    data['nome'] = nome;
    data['uf'] = uf;
    data['nome_localidade'] = nomeLocalidade;
    data['codigo_ibge'] = codigoIbge;
    data['tipo_logradouro'] = tipoLogradouro;
    data['nome_logradouro'] = nomeLogradouro;
    data['bairro'] = bairro;
    data['descricao'] = descricao;
    return data;
  }

  String toReadableAddress() {
    return "$cep - ${[
      '${tipoLogradouro ?? 'Ausente'} ${nomeLogradouro ?? 'Ausente'}',
      bairro ?? 'Ausente',
      nomeLocalidade ?? 'Ausente',
      uf ?? 'Ausente',
    ].join(", ")}";
  }
}
