enum ColorBank {
  orange('Laranja', '0xfffea00f'),
  red('Vermelho', '0xffff453b'),
  blue('Azul', '0xff2151C1'),
  green('Verde', '0xff2fd058'),
  brown('Marron', '0xff986633'),
  pink('Rosa', '0xfffe365e'),
  black('Preto', '0xff000000');

  final String nameColor;
  final String color;

  const ColorBank(this.nameColor, this.color);

  static List<String> getColor() {
    return values.map((color) => color.color).toList();
  }

  static List<ColorBank> get colorBank => values;
}
