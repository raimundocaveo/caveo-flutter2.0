class StringUtils {
  static String getInitials(String name) {
    if (name.isEmpty) return '';
    final splitName = name.split(' ');
    if (splitName.length == 1) return '${splitName[0]}'.toUpperCase();
    if (splitName.length > 3) {
      return "${splitName[0][0]}${splitName[1][0]}".toUpperCase();
    }
    return "${name[0]}${name[1]}".toUpperCase();
  }

  static String getMonthInitials(String date) {
    final month = date.split(' ')[0];
    return "${month[0].toUpperCase()}${month.substring(1, 3)}";
  }

  static String capitalize(String value) {
    return "${value[0].toUpperCase()}${value.substring(1)}";
  }

  static String getTheFirstTwoWordsOfASentence(String sentence, int size) {
    final words = sentence.split(' ');

    if (words.length == 1) return words.first;

    return '${words.elementAt(0)} ${words.elementAt(1)}';
  }

  static String formatCnpj(String cnpj) {
    final regExp = RegExp(r'^(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})$');

    return strip(cnpj).replaceAllMapped(regExp, (Match m) => '${m[1]}.${m[2]}.${m[3]}/${m[4]}-${m[5]}');
  }

  static String strip(String cnpj) {
    final regex = RegExp(r'[^\d]');
    cnpj = cnpj;

    return cnpj.replaceAll(regex, '');
  }
}
