class InvoiceData {
  final List<Faturado> faturado;
  final List<NaoFaturado> naoFaturado;

  InvoiceData({
    required this.faturado,
    required this.naoFaturado,
  });

  factory InvoiceData.fromJson(Map<String, dynamic> json) {
    return InvoiceData(
      faturado: (json['faturado'] as List<dynamic>)
          .map((item) => Faturado.fromJson(item as Map<String, dynamic>))
          .toList(),
      naoFaturado: (json['nao_faturado'] as List<dynamic>)
          .map((item) => NaoFaturado.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'faturado': faturado.map((item) => item.toJson()).toList(),
      'nao_faturado': naoFaturado.map((item) => item.toJson()).toList(),
    };
  }
}

class Faturado {
  final int total;
  final double valor;
  final int ano;
  final int mes;
  final int qtdeServico;

  Faturado({
    required this.total,
    required this.valor,
    required this.ano,
    required this.mes,
    required this.qtdeServico,
  });

  factory Faturado.fromJson(Map<String, dynamic> json) {
    return Faturado(
      total: json['total'],
      valor: (json['valor'] as num).toDouble(),
      ano: json['ano'],
      mes: json['mes'],
      qtdeServico: json['qtde_servico'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'valor': valor,
      'ano': ano,
      'mes': mes,
      'qtde_servico': qtdeServico,
    };
  }
}

class NaoFaturado {
  final int qtdeServico;
  final int total;
  final double valor;
  final int ano;
  final int mes;

  NaoFaturado({
    required this.qtdeServico,
    required this.total,
    required this.valor,
    required this.ano,
    required this.mes,
  });

  factory NaoFaturado.fromJson(Map<String, dynamic> json) {
    return NaoFaturado(
      qtdeServico: json['qtde_servico'],
      total: json['total'],
      valor: (json['valor'] as num).toDouble(),
      ano: json['ano'],
      mes: json['mes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'qtde_servico': qtdeServico,
      'total': total,
      'valor': valor,
      'ano': ano,
      'mes': mes,
    };
  }
}
