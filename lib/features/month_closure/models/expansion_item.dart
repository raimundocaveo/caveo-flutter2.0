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
}
