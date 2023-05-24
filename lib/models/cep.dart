class Cep {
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

  Cep.fromMap(Map<String, dynamic> map)
      : cep = map['cep'],
        tipo = map['tipo'],
        nome = map['nome'],
        uf = map['uf'],
        nomeLocalidade = map['nome_localidade'],
        codigoIbge = map['codigo_ibge'],
        tipoLogradouro = map['tipo_logradouro'],
        nomeLogradouro = map['nome_logradouro'],
        bairro = map['bairro'],
        descricao = map['descricao'];
}
