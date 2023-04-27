enum BrazilianStates {
  acre('AC'),
  amapa('AP'),
  amazonas('AM'),
  para('PA'),
  rondonia('RO'),
  roraima('RR'),
  tocantins('TO'),
  alagoas('AL'),
  bahia('BA'),
  ceara('CE'),
  maranhao('MA'),
  paraiba('PB'),
  pernambuco('PE'),
  piaui('PI'),
  rioGrandeDoNorte('RN'),
  sergipe('SE'),
  goias('GO'),
  matoGrosso('MT'),
  matoGrossoDoSul('MS'),
  distritoFederal('DF'),
  espiritoSanto('ES'),
  minasGerais('MG'),
  rioDeJaneiro('RJ'),
  saoPaulo('SP'),
  parana('PR'),
  rioGrandeDoSul('RS'),
  santaSatarina('SC');

  final String stateAcronym;
  const BrazilianStates(this.stateAcronym);

  static List<String> getStateAcronyms() {
    return values.map((state) => state.stateAcronym).toList();
  }
}
