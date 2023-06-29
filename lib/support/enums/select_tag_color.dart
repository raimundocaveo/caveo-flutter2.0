import '../utils/localize.dart';

enum SelectTagColor {
  orange('0xfffea00f'),
  red('0xffff453b'),
  blue('0xff2151C1'),
  green('0xff2fd058'),
  brown('0xff986633'),
  pink('0xfffe365e'),
  black('0xff000000');

  final String color;

  const SelectTagColor(this.color);

  static List<String> getColor() {
    return values.map((color) => color.color).toList();
  }

  static List<SelectTagColor> get colorBank => values;

  String get nameColor {
    final l10n = Localize.instance.l10n;

    switch (this) {
      case SelectTagColor.orange:
        return l10n.colorBankOrangeLabel;
      case SelectTagColor.red:
        return l10n.colorBankRedLabel;
      case SelectTagColor.blue:
        return l10n.colorBankBlueLabel;
      case SelectTagColor.green:
        return l10n.colorBankGreenLabel;
      case SelectTagColor.brown:
        return l10n.colorBankBrownLabel;
      case SelectTagColor.pink:
        return l10n.colorBankPinkLabel;
      case SelectTagColor.black:
        return l10n.colorBankBlackLabel;
    }
  }
}
