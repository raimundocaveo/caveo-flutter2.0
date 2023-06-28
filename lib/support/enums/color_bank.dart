import '../utils/localize.dart';

final _l10n = Localize.instance.l10n;

enum ColorBank {
  orange('0xfffea00f'),
  red('0xffff453b'),
  blue('0xff2151C1'),
  green('0xff2fd058'),
  brown('0xff986633'),
  pink('0xfffe365e'),
  black('0xff000000');

  final String color;

  const ColorBank(this.color);

  static List<String> getColor() {
    return values.map((color) => color.color).toList();
  }

  static List<ColorBank> get colorBank => values;

  String get nameColor {
    final l10n = Localize.instance.l10n;

    switch (this) {
      case ColorBank.orange:
        return l10n.colorBankOrangeLabel;
      case ColorBank.red:
        return l10n.colorBankRedLabel;
      case ColorBank.blue:
        return l10n.colorBankBlueLabel;
      case ColorBank.green:
        return l10n.colorBankGreenLabel;
      case ColorBank.brown:
        return l10n.colorBankBrownLabel;
      case ColorBank.pink:
        return l10n.colorBankPinkLabel;
      case ColorBank.black:
        return l10n.colorBankBlackLabel;
    }
  }
}
