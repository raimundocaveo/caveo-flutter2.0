enum BrazilianStates {
  unidadeFederativa('UF', 'Unidade Federativa'),
  acre('AC', 'Acre'),
  amapa('AP', 'Amapá'),
  amazonas('AM', 'Amazonas'),
  para('PA', 'Pará'),
  rondonia('RO', 'Rondônia'),
  roraima('RR', 'Roraima'),
  tocantins('TO', 'Tocantis'),
  alagoas('AL', 'Alagoas'),
  bahia('BA', 'Bahia'),
  ceara('CE', 'Ceará'),
  maranhao('MA', 'Maranhão'),
  paraiba('PB', 'Paraíba'),
  pernambuco('PE', 'Pernanbuco'),
  piaui('PI', 'Piauí'),
  rioGrandeDoNorte('RN', 'Rio Grande do Norte'),
  sergipe('SE', 'Sergipe'),
  goias('GO', 'Goiás'),
  matoGrosso('MT', 'Mato Grosso'),
  matoGrossoDoSul('MS', 'Mato Grosso do Sul'),
  distritoFederal('DF', 'Distrito Federal'),
  espiritoSanto('ES', 'Espírito Santo'),
  minasGerais('MG', 'Minas Gerais'),
  rioDeJaneiro('RJ', 'Rio de Janeiro'),
  saoPaulo('SP', 'São Paulo'),
  parana('PR', 'Paraná'),
  rioGrandeDoSul('RS', 'Rio Grande do Sul'),
  santaSatarina('SC', 'Santa Catarina');

  final String stateAcronym;
  final String stateName;

  const BrazilianStates(this.stateAcronym, this.stateName);

  static List<String> getStateAcronyms() {
    return values.map((state) => state.stateAcronym).toList();
  }

  static List<String> getStateNames() {
    return values.map((state) => state.stateName).toList();
  }

  static List<BrazilianStates> get getState => values;
}
