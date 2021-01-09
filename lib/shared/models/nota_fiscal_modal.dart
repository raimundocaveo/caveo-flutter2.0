class NotaFiscal {
  String id;
  String fatura;
  String empresa;
  String cliente;
  String descricao;
  double valorServicos;
  String dataEmissao;
  String dataAutorizacao;
  String dataCancelamento;
  String nfseStatus;
  bool nfseEnviada;
  String nfseMotivo;
  String nfseJustificativa;
  String nfseSerie;
  String nfseNumero;
  String nfseCodigoVerificacao;
  String urlDownloadXml;
  String urlDownloadPdf;
  String observacoes;

  NotaFiscal(
      {this.id,
      this.fatura,
      this.empresa,
      this.cliente,
      this.descricao,
      this.valorServicos,
      this.dataEmissao,
      this.dataAutorizacao,
      this.dataCancelamento,
      this.nfseStatus,
      this.nfseEnviada,
      this.nfseMotivo,
      this.nfseJustificativa,
      this.nfseSerie,
      this.nfseNumero,
      this.nfseCodigoVerificacao,
      this.urlDownloadXml,
      this.urlDownloadPdf,
      this.observacoes});

  NotaFiscal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fatura = json['fatura'];
    empresa = json['empresa'];
    cliente = json['cliente'];
    descricao = json['descricao'];
    valorServicos = json['valor_servicos'];
    dataEmissao = json['data_emissao'];
    dataAutorizacao = json['data_autorizacao'];
    dataCancelamento = json['data_cancelamento'];
    nfseStatus = json['nfse_status'];
    nfseEnviada = json['nfse_enviada'];
    nfseMotivo = json['nfse_motivo'];
    nfseJustificativa = json['nfse_justificativa'];
    nfseSerie = json['nfse_serie'];
    nfseNumero = json['nfse_numero'];
    nfseCodigoVerificacao = json['nfse_codigo_verificacao'];
    urlDownloadXml = json['url_download_xml'];
    urlDownloadPdf = json['url_download_pdf'];
    observacoes = json['observacoes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fatura'] = this.fatura;
    data['empresa'] = this.empresa;
    data['cliente'] = this.cliente;
    data['descricao'] = this.descricao;
    data['valor_servicos'] = this.valorServicos;
    data['data_emissao'] = this.dataEmissao;
    data['data_autorizacao'] = this.dataAutorizacao;
    data['data_cancelamento'] = this.dataCancelamento;
    data['nfse_status'] = this.nfseStatus;
    data['nfse_enviada'] = this.nfseEnviada;
    data['nfse_motivo'] = this.nfseMotivo;
    data['nfse_justificativa'] = this.nfseJustificativa;
    data['nfse_serie'] = this.nfseSerie;
    data['nfse_numero'] = this.nfseNumero;
    data['nfse_codigo_verificacao'] = this.nfseCodigoVerificacao;
    data['url_download_xml'] = this.urlDownloadXml;
    data['url_download_pdf'] = this.urlDownloadPdf;
    data['observacoes'] = this.observacoes;
    return data;
  }
}
