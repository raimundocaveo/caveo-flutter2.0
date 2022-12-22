import '../../../support/utils/constants.dart';

class ExpansionItem {
  final String type;
  final double value;

  ExpansionItem({
    required this.type,
    required this.value,
  });

  String get iconPath {
    if (type == 'PROL') {
      return Constants.icSheetMoneyPath;
    }
    return Constants.icSheetPercentPath;
  }

  String get typeDecription {
    if (type == 'DAS') return 'Pagamento da DAS';
    if (type == 'DRF') return 'Pagamento do INSS';
    if (type == 'GA') return 'Pagamento do IRPF';
    if (type == 'PROL') return 'Salário';

    return 'Outros';
  }
}
